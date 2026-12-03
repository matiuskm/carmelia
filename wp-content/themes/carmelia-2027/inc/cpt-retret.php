<?php
/**
 * Custom Post Type: Jadwal Retret, plus its Lokasi Retret taxonomy.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

/**
 * Post type + taxonomy registration.
 */
function carmelia_register_retret_cpt() {
	register_post_type( 'retret', array(
		'labels' => array(
			'name'          => __( 'Jadwal Retret', 'carmelia' ),
			'singular_name' => __( 'Retret', 'carmelia' ),
			'add_new_item'  => __( 'Tambah Jadwal Retret', 'carmelia' ),
			'edit_item'     => __( 'Edit Jadwal Retret', 'carmelia' ),
			'all_items'     => __( 'Jadwal Retret', 'carmelia' ),
		),
		'public'       => false,
		'show_ui'      => true,
		'show_in_menu' => true,
		'menu_icon'    => 'dashicons-calendar-alt',
		'supports'     => array( 'title' ),
	) );

	register_post_meta( 'retret', 'tanggal_mulai', array(
		'show_in_rest'  => true,
		'single'        => true,
		'type'          => 'string',
		'auth_callback' => function () {
			return current_user_can( 'edit_posts' );
		},
	) );

	register_post_meta( 'retret', 'tanggal_selesai', array(
		'show_in_rest'  => true,
		'single'        => true,
		'type'          => 'string',
		'auth_callback' => function () {
			return current_user_can( 'edit_posts' );
		},
	) );
}
add_action( 'init', 'carmelia_register_retret_cpt' );

function carmelia_register_lokasi_retret_taxonomy() {
	register_taxonomy( 'lokasi_retret', 'retret', array(
		'labels' => array(
			'name'          => __( 'Lokasi Retret', 'carmelia' ),
			'singular_name' => __( 'Lokasi Retret', 'carmelia' ),
			'menu_name'     => __( 'Lokasi Retret', 'carmelia' ),
			'add_new_item'  => __( 'Tambah Lokasi', 'carmelia' ),
			'edit_item'     => __( 'Edit Lokasi', 'carmelia' ),
		),
		'public'            => false,
		'show_ui'           => true,
		'show_admin_column' => true,
		'hierarchical'      => false,
		// Rendered manually as a single-select radio list in the meta box below —
		// a retret only ever happens in one place, so the default (multi-select)
		// tag box would let someone assign it to two locations by mistake.
		'meta_box_cb'       => false,
	) );

	foreach ( array_keys( carmelia_lokasi_retret_meta_fields() ) as $field_key ) {
		register_term_meta( 'lokasi_retret', $field_key, array(
			'show_in_rest'  => true,
			'single'        => true,
			'type'          => 'string',
			'auth_callback' => function () {
				return current_user_can( 'manage_categories' );
			},
		) );
	}
}
add_action( 'init', 'carmelia_register_lokasi_retret_taxonomy' );

/**
 * Contact fields stored as term meta on each Lokasi Retret term.
 */
function carmelia_lokasi_retret_meta_fields() {
	return array(
		'contact_person' => __( 'Nama Resepsionis / Contact Person', 'carmelia' ),
		'phone'           => __( 'Telepon', 'carmelia' ),
		'whatsapp'        => __( 'WhatsApp', 'carmelia' ),
		'email'           => __( 'Email', 'carmelia' ),
	);
}

function carmelia_lokasi_retret_add_form_fields() {
	foreach ( carmelia_lokasi_retret_meta_fields() as $key => $label ) {
		?>
		<div class="form-field">
			<label for="carmelia_<?php echo esc_attr( $key ); ?>"><?php echo esc_html( $label ); ?></label>
			<input type="text" name="carmelia_<?php echo esc_attr( $key ); ?>" id="carmelia_<?php echo esc_attr( $key ); ?>" value="" />
		</div>
		<?php
	}
}
add_action( 'lokasi_retret_add_form_fields', 'carmelia_lokasi_retret_add_form_fields' );

function carmelia_lokasi_retret_edit_form_fields( $term ) {
	foreach ( carmelia_lokasi_retret_meta_fields() as $key => $label ) {
		$value = get_term_meta( $term->term_id, $key, true );
		?>
		<tr class="form-field">
			<th scope="row"><label for="carmelia_<?php echo esc_attr( $key ); ?>"><?php echo esc_html( $label ); ?></label></th>
			<td><input type="text" name="carmelia_<?php echo esc_attr( $key ); ?>" id="carmelia_<?php echo esc_attr( $key ); ?>" value="<?php echo esc_attr( $value ); ?>" /></td>
		</tr>
		<?php
	}
}
add_action( 'lokasi_retret_edit_form_fields', 'carmelia_lokasi_retret_edit_form_fields' );

function carmelia_lokasi_retret_save_meta( $term_id ) {
	if ( ! current_user_can( 'manage_categories' ) ) {
		return;
	}
	foreach ( array_keys( carmelia_lokasi_retret_meta_fields() ) as $key ) {
		if ( isset( $_POST[ 'carmelia_' . $key ] ) ) {
			update_term_meta( $term_id, $key, sanitize_text_field( wp_unslash( $_POST[ 'carmelia_' . $key ] ) ) );
		}
	}
}
add_action( 'created_lokasi_retret', 'carmelia_lokasi_retret_save_meta' );
add_action( 'edited_lokasi_retret', 'carmelia_lokasi_retret_save_meta' );

/**
 * Meta box: tanggal mulai/selesai + lokasi (single-select radio).
 */
function carmelia_retret_meta_box() {
	add_meta_box( 'carmelia_retret_details', __( 'Tanggal & Lokasi', 'carmelia' ), 'carmelia_retret_meta_box_html', 'retret', 'side', 'high' );
}
add_action( 'add_meta_boxes', 'carmelia_retret_meta_box' );

function carmelia_retret_meta_box_html( $post ) {
	wp_nonce_field( 'carmelia_retret_save', 'carmelia_retret_nonce' );
	$start = get_post_meta( $post->ID, 'tanggal_mulai', true );
	$end   = get_post_meta( $post->ID, 'tanggal_selesai', true );
	?>
	<p>
		<label for="carmelia_tanggal_mulai"><?php esc_html_e( 'Tanggal Mulai', 'carmelia' ); ?></label><br />
		<input type="date" id="carmelia_tanggal_mulai" name="carmelia_tanggal_mulai" value="<?php echo esc_attr( $start ); ?>" style="width:100%;" required />
	</p>
	<p>
		<label for="carmelia_tanggal_selesai"><?php esc_html_e( 'Tanggal Selesai', 'carmelia' ); ?></label><br />
		<input type="date" id="carmelia_tanggal_selesai" name="carmelia_tanggal_selesai" value="<?php echo esc_attr( $end ); ?>" style="width:100%;" required />
		<br /><span class="description"><?php esc_html_e( 'Sama dengan tanggal mulai kalau acaranya cuma 1 hari.', 'carmelia' ); ?></span>
	</p>
	<hr />
	<p><strong><?php esc_html_e( 'Lokasi', 'carmelia' ); ?></strong></p>
	<?php
	$terms      = get_terms( array( 'taxonomy' => 'lokasi_retret', 'hide_empty' => false ) );
	$current    = wp_get_post_terms( $post->ID, 'lokasi_retret', array( 'fields' => 'ids' ) );
	$current_id = ! empty( $current ) ? (int) $current[0] : 0;

	if ( empty( $terms ) || is_wp_error( $terms ) ) {
		printf( '<p>%s</p>', esc_html__( 'Belum ada lokasi. Tambahkan dulu di menu "Lokasi Retret".', 'carmelia' ) );
		return;
	}

	foreach ( $terms as $term ) {
		printf(
			'<label style="display:block;margin-bottom:4px;"><input type="radio" name="carmelia_lokasi_retret" value="%1$d" %2$s /> %3$s</label>',
			(int) $term->term_id,
			checked( $current_id, $term->term_id, false ),
			esc_html( $term->name )
		);
	}
}

function carmelia_retret_save_meta( $post_id ) {
	if ( ! isset( $_POST['carmelia_retret_nonce'] ) || ! wp_verify_nonce( $_POST['carmelia_retret_nonce'], 'carmelia_retret_save' ) ) {
		return;
	}
	if ( ! current_user_can( 'edit_post', $post_id ) ) {
		return;
	}
	if ( isset( $_POST['carmelia_tanggal_mulai'] ) ) {
		update_post_meta( $post_id, 'tanggal_mulai', sanitize_text_field( wp_unslash( $_POST['carmelia_tanggal_mulai'] ) ) );
	}
	if ( isset( $_POST['carmelia_tanggal_selesai'] ) ) {
		update_post_meta( $post_id, 'tanggal_selesai', sanitize_text_field( wp_unslash( $_POST['carmelia_tanggal_selesai'] ) ) );
	}
	if ( isset( $_POST['carmelia_lokasi_retret'] ) ) {
		wp_set_post_terms( $post_id, array( (int) $_POST['carmelia_lokasi_retret'] ), 'lokasi_retret', false );
	}
}
add_action( 'save_post_retret', 'carmelia_retret_save_meta' );

/**
 * Admin list columns: show lokasi + tanggal at a glance.
 */
function carmelia_retret_columns( $columns ) {
	$new = array();
	foreach ( $columns as $key => $label ) {
		$new[ $key ] = $label;
		if ( 'title' === $key ) {
			$new['lokasi_retret'] = __( 'Lokasi', 'carmelia' );
			$new['tanggal']       = __( 'Tanggal', 'carmelia' );
		}
	}
	return $new;
}
add_filter( 'manage_retret_posts_columns', 'carmelia_retret_columns' );

function carmelia_retret_column_content( $column, $post_id ) {
	if ( 'lokasi_retret' === $column ) {
		$terms = get_the_terms( $post_id, 'lokasi_retret' );
		echo ( $terms && ! is_wp_error( $terms ) ) ? esc_html( $terms[0]->name ) : '—';
	}
	if ( 'tanggal' === $column ) {
		$start = get_post_meta( $post_id, 'tanggal_mulai', true );
		$end   = get_post_meta( $post_id, 'tanggal_selesai', true );
		echo $start ? esc_html( carmelia_format_retret_range_from_strings( $start, $end ) ) : '—';
	}
}
add_action( 'manage_retret_posts_custom_column', 'carmelia_retret_column_content', 10, 2 );

/**
 * Date helpers (Indonesian month names — the client's poster uses these,
 * not WordPress's site-locale date formatting).
 */
function carmelia_id_month_name( $month_num ) {
	$names = array( 1 => 'Januari', 2 => 'Februari', 3 => 'Maret', 4 => 'April', 5 => 'Mei', 6 => 'Juni', 7 => 'Juli', 8 => 'Agustus', 9 => 'September', 10 => 'Oktober', 11 => 'November', 12 => 'Desember' );
	return isset( $names[ $month_num ] ) ? $names[ $month_num ] : '';
}

function carmelia_id_month_abbr( $month_num ) {
	$names = array( 1 => 'Jan', 2 => 'Feb', 3 => 'Mar', 4 => 'Apr', 5 => 'Mei', 6 => 'Jun', 7 => 'Jul', 8 => 'Agu', 9 => 'Sep', 10 => 'Okt', 11 => 'Nov', 12 => 'Des' );
	return isset( $names[ $month_num ] ) ? $names[ $month_num ] : '';
}

/**
 * "23–26" within a month, "30 Jun–5 Jul" across months,
 * "31 Des '26–1 Jan '27" across years.
 */
function carmelia_format_retret_range( DateTime $start, DateTime $end ) {
	if ( $start->format( 'Y-m-d' ) === $end->format( 'Y-m-d' ) ) {
		return $start->format( 'j' );
	}

	$same_month = $start->format( 'Y-m' ) === $end->format( 'Y-m' );
	if ( $same_month ) {
		return $start->format( 'j' ) . '–' . $end->format( 'j' );
	}

	$same_year    = $start->format( 'Y' ) === $end->format( 'Y' );
	$start_label  = $start->format( 'j' ) . ' ' . carmelia_id_month_abbr( (int) $start->format( 'n' ) );
	$end_label    = $end->format( 'j' ) . ' ' . carmelia_id_month_abbr( (int) $end->format( 'n' ) );
	if ( ! $same_year ) {
		$start_label .= " '" . $start->format( 'y' );
		$end_label   .= " '" . $end->format( 'y' );
	}
	return $start_label . '–' . $end_label;
}

function carmelia_format_retret_range_from_strings( $start_str, $end_str ) {
	try {
		$start = new DateTime( $start_str );
		$end   = new DateTime( $end_str ? $end_str : $start_str );
	} catch ( Exception $e ) {
		return $start_str;
	}
	return carmelia_format_retret_range( $start, $end );
}

/**
 * All published retret entries, grouped by month ("2026-04" => [...]),
 * sorted chronologically. Used by template-jadwal-retret.php.
 */
function carmelia_get_jadwal_retret_groups() {
	$query = new WP_Query( array(
		'post_type'      => 'retret',
		'posts_per_page' => -1,
		'post_status'    => 'publish',
		'meta_key'       => 'tanggal_mulai',
		'orderby'        => 'meta_value',
		'order'          => 'ASC',
		'no_found_rows'  => true,
	) );

	$groups = array();

	foreach ( $query->posts as $post ) {
		$start_str = get_post_meta( $post->ID, 'tanggal_mulai', true );
		$end_str   = get_post_meta( $post->ID, 'tanggal_selesai', true );
		if ( ! $start_str ) {
			continue;
		}

		try {
			$start = new DateTime( $start_str );
			$end   = new DateTime( $end_str ? $end_str : $start_str );
		} catch ( Exception $e ) {
			continue;
		}

		$terms    = get_the_terms( $post->ID, 'lokasi_retret' );
		$loc_term = ( $terms && ! is_wp_error( $terms ) ) ? $terms[0] : null;

		$group_key = $start->format( 'Y-m' );
		if ( ! isset( $groups[ $group_key ] ) ) {
			$groups[ $group_key ] = array(
				'label'   => carmelia_id_month_name( (int) $start->format( 'n' ) ) . ' ' . $start->format( 'Y' ),
				'entries' => array(),
			);
		}

		$groups[ $group_key ]['entries'][] = array(
			'id'          => $post->ID,
			'title'       => get_the_title( $post ),
			'start'       => $start,
			'end'         => $end,
			'range_label' => carmelia_format_retret_range( $start, $end ),
			'loc_slug'    => $loc_term ? $loc_term->slug : '',
			'loc_name'    => $loc_term ? $loc_term->name : __( 'Tanpa lokasi', 'carmelia' ),
		);
	}

	return $groups;
}

/**
 * Whether two schedule entries' date ranges overlap.
 */
function carmelia_retret_overlaps( array $a, array $b ) {
	return $a['start'] <= $b['end'] && $b['start'] <= $a['end'];
}
