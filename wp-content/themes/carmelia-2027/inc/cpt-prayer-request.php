<?php
/**
 * Custom Post Type: Prayer Request + frontend submission handler.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

function carmelia_register_prayer_request_cpt() {
	register_post_type( 'prayer_request', array(
		'labels' => array(
			'name'          => __( 'Prayer Requests', 'carmelia' ),
			'singular_name' => __( 'Prayer Request', 'carmelia' ),
			'all_items'     => __( 'Prayer Requests', 'carmelia' ),
		),
		'public'       => false,
		'show_ui'      => true,
		'show_in_menu' => true,
		'menu_icon'    => 'dashicons-heart',
		'supports'     => array( 'title', 'editor' ),
		'capabilities' => array(
			'create_posts' => 'do_not_allow',
		),
		'map_meta_cap' => true,
	) );
}
add_action( 'init', 'carmelia_register_prayer_request_cpt' );

/**
 * Render the prayer intention form (used by template-parts/sidebar-prayer-form.php).
 */
function carmelia_prayer_form() {
	?>
	<form class="prayer-form" method="post" action="<?php echo esc_url( admin_url( 'admin-post.php' ) ); ?>">
		<input type="hidden" name="action" value="carmelia_prayer_request" />
		<?php $started = time(); ?>
		<input type="hidden" name="redirect_to" value="<?php echo esc_url( remove_query_arg( 'prayer_sent', home_url( add_query_arg( null, null ) ) ) ); ?>" />
		<input type="hidden" name="prayer_started" value="<?php echo esc_attr( $started ); ?>" />
		<input type="hidden" name="prayer_sig" value="<?php echo esc_attr( hash_hmac( 'sha256', (string) $started, wp_salt() ) ); ?>" />
		<div aria-hidden="true" style="position:absolute;left:-9999px;">
			<input type="text" name="prayer_website" tabindex="-1" autocomplete="off" />
		</div>

		<div class="form-row">
			<label for="prayer_name"><?php esc_html_e( 'Nama', 'carmelia' ); ?></label>
			<input type="text" id="prayer_name" name="prayer_name" maxlength="100" required />
		</div>
		<div class="form-row">
			<label for="prayer_email"><?php esc_html_e( 'Email', 'carmelia' ); ?></label>
			<input type="email" id="prayer_email" name="prayer_email" maxlength="100" required />
		</div>
		<div class="form-row">
			<label for="prayer_type"><?php esc_html_e( 'Jenis Intensi', 'carmelia' ); ?></label>
			<select id="prayer_type" name="prayer_type">
				<?php foreach ( carmelia_prayer_types() as $t ) : ?>
					<option value="<?php echo esc_attr( $t ); ?>"><?php echo esc_html( $t ); ?></option>
				<?php endforeach; ?>
			</select>
		</div>
		<div class="form-row">
			<label for="prayer_intention"><?php esc_html_e( 'Intensi Doa', 'carmelia' ); ?></label>
			<textarea id="prayer_intention" name="prayer_intention" rows="4" maxlength="2000" required></textarea>
		</div>
		<button type="submit" class="btn btn-primary btn-block"><?php esc_html_e( 'Kirim Intensi Doa', 'carmelia' ); ?></button>

	</form>
	<?php if ( isset( $_GET['prayer_sent'] ) ) : ?>
		<div class="toast" role="status"><?php esc_html_e( 'Terima kasih, intensi doa Anda telah kami terima.', 'carmelia' ); ?></div>
	<?php endif; ?>
	<?php
}

function carmelia_prayer_types() {
	return array( 'Permohonan & Kesembuhan', 'Ucapan Syukur', 'Keluarga & Panggilan', 'Arwah Saudara Beriman' );
}

/**
 * Honeypot filled, submitted under 3s, Cyrillic text, or links = spam.
 * ponytail: time-trap goes stale if the page is full-page cached; honeypot + content filter still apply.
 */
function carmelia_is_prayer_spam( $name, $intention, $honeypot, $started, $now ) {
	if ( '' !== trim( $honeypot ) ) {
		return true;
	}
	if ( $started <= 0 || ( $now - $started ) < 3 ) {
		return true;
	}
	$text = $name . ' ' . $intention;
	return (bool) preg_match( '/\p{Cyrillic}|https?:\/\/|www\.|\[url|<a\s/iu', $text );
}

function carmelia_handle_prayer_request_submission() {
	$name      = isset( $_POST['prayer_name'] ) ? mb_substr( sanitize_text_field( wp_unslash( $_POST['prayer_name'] ) ), 0, 100 ) : '';
	$email     = isset( $_POST['prayer_email'] ) ? sanitize_email( wp_unslash( $_POST['prayer_email'] ) ) : '';
	$type      = isset( $_POST['prayer_type'] ) ? sanitize_text_field( wp_unslash( $_POST['prayer_type'] ) ) : '';
	$type      = in_array( $type, carmelia_prayer_types(), true ) ? $type : '';
	$intention = isset( $_POST['prayer_intention'] ) ? mb_substr( sanitize_textarea_field( wp_unslash( $_POST['prayer_intention'] ) ), 0, 2000 ) : '';
	$redirect  = isset( $_POST['redirect_to'] ) ? esc_url_raw( wp_unslash( $_POST['redirect_to'] ) ) : home_url( '/' );

	$honeypot  = isset( $_POST['prayer_website'] ) ? (string) wp_unslash( $_POST['prayer_website'] ) : '';
	$started   = isset( $_POST['prayer_started'] ) ? (int) $_POST['prayer_started'] : 0;
	$sig       = isset( $_POST['prayer_sig'] ) ? (string) wp_unslash( $_POST['prayer_sig'] ) : '';

	// Signed timestamp replaces the nonce: it can't be forged, and it survives page caching.
	if ( ! hash_equals( hash_hmac( 'sha256', (string) $started, wp_salt() ), $sig ) ) {
		$started = 0;
	}

	// Spam is dropped silently: same redirect as success so bots learn nothing.
	if ( '' !== $name && '' !== $intention && is_email( $email ) && ! carmelia_is_prayer_spam( $name, $intention, $honeypot, $started, time() ) ) {
		$post_id = wp_insert_post( array(
			'post_type'    => 'prayer_request',
			'post_title'   => $name,
			'post_content' => $intention,
			'post_status'  => 'pending',
			'meta_input'   => array( '_prayer_email' => $email, '_prayer_type' => $type ),
		) );

		if ( $post_id && ! is_wp_error( $post_id ) ) {
			carmelia_send_prayer_request_email( $name, $email, $intention, $type );
		}
	}

	wp_safe_redirect( add_query_arg( 'prayer_sent', '1', $redirect ) );
	exit;
}
add_action( 'admin_post_carmelia_prayer_request', 'carmelia_handle_prayer_request_submission' );
add_action( 'admin_post_nopriv_carmelia_prayer_request', 'carmelia_handle_prayer_request_submission' );

/**
 * Notify whoever's set in Appearance > Customize > Prayer Requests
 * whenever a new prayer intention comes in. Falls back to the site's
 * admin email only if that setting was never filled in.
 */
function carmelia_send_prayer_request_email( $name, $email, $intention, $type = '' ) {
	$to = get_theme_mod( 'carmelia_prayer_notify_email', get_option( 'admin_email' ) );
	if ( ! is_email( $to ) ) {
		$to = get_option( 'admin_email' );
	}
	$subject = sprintf(
		/* translators: %s = name of the person submitting the prayer intention */
		__( 'Intensi Doa Baru dari %s', 'carmelia' ),
		$name
	);
	$body = sprintf(
		"%s: %s\n%s: %s\n%s: %s\n\n%s:\n%s\n\n%s",
		__( 'Nama', 'carmelia' ),
		$name,
		__( 'Email', 'carmelia' ),
		$email,
		__( 'Jenis', 'carmelia' ),
		$type ? $type : '-',
		__( 'Intensi Doa', 'carmelia' ),
		$intention,
		__( 'Lihat & kelola di wp-admin > Prayer Requests.', 'carmelia' )
	);
	// Reply-To = pengirim, jadi admin tinggal klik Balas. Name & email sudah disanitasi (tanpa newline).
	wp_mail( $to, $subject, $body, array( 'Reply-To: ' . $name . ' <' . $email . '>' ) );
}

/**
 * Prayer-form anchor. Templates without the sidebar (pages, 404) have no #prayer-request,
 * so send them to the homepage form instead.
 */
function carmelia_prayer_url() {
	$no_sidebar = ( is_page() && ! is_front_page() ) || is_404();
	return $no_sidebar ? home_url( '/#prayer-request' ) : '#prayer-request';
}

/**
 * Status internal (bukan publish): CPT ini non-public, jadi status ini hanya penanda di wp-admin.
 */
function carmelia_prayer_statuses() {
	return array(
		'pending'       => __( 'Baru', 'carmelia' ),
		'prayer_read'   => __( 'Sudah Dibaca', 'carmelia' ),
		'prayer_prayed' => __( 'Sudah Didoakan', 'carmelia' ),
	);
}

function carmelia_register_prayer_statuses() {
	foreach ( array( 'prayer_read' => 'Sudah Dibaca', 'prayer_prayed' => 'Sudah Didoakan' ) as $slug => $label ) {
		register_post_status( $slug, array(
			'label'                     => $label,
			'public'                    => false,
			'internal'                  => false,
			'show_in_admin_all_list'    => true,
			'show_in_admin_status_list' => true,
			/* translators: %s = jumlah */
			'label_count'               => _n_noop( $label . ' <span class="count">(%s)</span>', $label . ' <span class="count">(%s)</span>' ),
		) );
	}
}
add_action( 'init', 'carmelia_register_prayer_statuses' );

// Ganti kotak Publish bawaan dengan pilihan status sendiri, supaya tombol Publish tidak ada.
// Field bernama post_status, jadi WordPress menyimpannya sendiri tanpa kode save tambahan.
add_action( 'add_meta_boxes_prayer_request', function () {
	remove_meta_box( 'submitdiv', 'prayer_request', 'side' );
	add_meta_box( 'carmelia_prayer_box', __( 'Status & Kontak', 'carmelia' ), 'carmelia_prayer_metabox', 'prayer_request', 'side', 'high' );
} );

function carmelia_prayer_metabox( $post ) {
	$email = get_post_meta( $post->ID, '_prayer_email', true );
	?>
	<p><strong><?php esc_html_e( 'Email', 'carmelia' ); ?>:</strong>
		<?php echo $email ? '<a href="' . esc_url( 'mailto:' . $email ) . '">' . esc_html( $email ) . '</a>' : '&mdash;'; ?></p>
	<?php $type = get_post_meta( $post->ID, '_prayer_type', true ); ?>
	<?php if ( $type ) : ?>
		<p><strong><?php esc_html_e( 'Jenis', 'carmelia' ); ?>:</strong> <?php echo esc_html( $type ); ?></p>
	<?php endif; ?>
	<p><label for="post_status"><strong><?php esc_html_e( 'Status', 'carmelia' ); ?></strong></label></p>
	<select name="post_status" id="post_status" style="width:100%">
		<?php foreach ( carmelia_prayer_statuses() as $slug => $label ) : ?>
			<option value="<?php echo esc_attr( $slug ); ?>" <?php selected( $post->post_status, $slug ); ?>><?php echo esc_html( $label ); ?></option>
		<?php endforeach; ?>
	</select>
	<p>
		<?php submit_button( __( 'Simpan', 'carmelia' ), 'primary', 'save', false ); ?>
		<a href="<?php echo esc_url( get_delete_post_link( $post->ID ) ); ?>" class="submitdelete" style="float:right;line-height:2.4"><?php esc_html_e( 'Buang', 'carmelia' ); ?></a>
	</p>
	<?php
}

add_filter( 'manage_prayer_request_posts_columns', function ( $cols ) {
	return array(
		'cb'      => $cols['cb'],
		'title'   => __( 'Nama', 'carmelia' ),
		'email'   => __( 'Email', 'carmelia' ),
		'pstatus' => __( 'Status', 'carmelia' ),
		'date'    => $cols['date'],
	);
} );

add_action( 'manage_prayer_request_posts_custom_column', function ( $col, $post_id ) {
	if ( 'email' === $col ) {
		$email = get_post_meta( $post_id, '_prayer_email', true );
		echo $email ? '<a href="' . esc_url( 'mailto:' . $email ) . '">' . esc_html( $email ) . '</a>' : '&mdash;';
	} elseif ( 'pstatus' === $col ) {
		$statuses = carmelia_prayer_statuses();
		$status   = get_post_status( $post_id );
		echo esc_html( $statuses[ $status ] ?? $status );
	}
}, 10, 2 );

// Quick Edit tidak mengenal status kustom dan bisa menimpanya; ubah status lewat halaman edit saja.
add_filter( 'post_row_actions', function ( $actions, $post ) {
	if ( 'prayer_request' === $post->post_type ) {
		unset( $actions['inline hide-if-no-js'] );
	}
	return $actions;
}, 10, 2 );
