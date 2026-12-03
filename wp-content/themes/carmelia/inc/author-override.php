<?php
/**
 * Author name override: lets whoever is publishing (e.g. an admin) credit
 * a different person as the author, without needing to create a WP user
 * account for every writer. Falls back to the logged-in author's display
 * name when left blank.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

function carmelia_author_override_meta_box() {
	add_meta_box(
		'carmelia_author_override',
		__( 'Author', 'carmelia' ),
		'carmelia_author_override_meta_box_html',
		'post',
		'side',
		'high'
	);
}
add_action( 'add_meta_boxes', 'carmelia_author_override_meta_box' );

function carmelia_author_override_meta_box_html( $post ) {
	wp_nonce_field( 'carmelia_author_override_save', 'carmelia_author_override_nonce' );
	$value = get_post_meta( $post->ID, '_carmelia_author_name', true );
	?>
	<label for="carmelia_author_name"><?php esc_html_e( 'Display as (optional)', 'carmelia' ); ?></label>
	<input type="text" id="carmelia_author_name" name="carmelia_author_name" value="<?php echo esc_attr( $value ); ?>" style="width:100%;margin-top:6px;" placeholder="<?php echo esc_attr( get_the_author_meta( 'display_name', $post->post_author ) ); ?>" />
	<p style="margin-top:8px;color:#666;font-size:12px;">
		<?php esc_html_e( 'Kosongkan untuk pakai nama akun WordPress yang login (di atas). Isi kalau artikel ini ditulis orang lain.', 'carmelia' ); ?>
	</p>
	<?php
}

function carmelia_author_override_save( $post_id ) {
	if ( ! isset( $_POST['carmelia_author_override_nonce'] ) || ! wp_verify_nonce( $_POST['carmelia_author_override_nonce'], 'carmelia_author_override_save' ) ) {
		return;
	}
	if ( defined( 'DOING_AUTOSAVE' ) && DOING_AUTOSAVE ) {
		return;
	}
	if ( ! current_user_can( 'edit_post', $post_id ) ) {
		return;
	}

	$name = isset( $_POST['carmelia_author_name'] ) ? sanitize_text_field( wp_unslash( $_POST['carmelia_author_name'] ) ) : '';

	if ( '' !== $name ) {
		update_post_meta( $post_id, '_carmelia_author_name', $name );
	} else {
		delete_post_meta( $post_id, '_carmelia_author_name' );
	}
}
add_action( 'save_post_post', 'carmelia_author_override_save' );

/**
 * Get the display name for a post: the override if set, otherwise the
 * WP user's display_name.
 */
function carmelia_get_author_name( $post_id = null ) {
	$post_id = $post_id ? $post_id : get_the_ID();
	$override = get_post_meta( $post_id, '_carmelia_author_name', true );
	if ( $override ) {
		return $override;
	}
	return get_the_author_meta( 'display_name', get_post_field( 'post_author', $post_id ) );
}

/**
 * Echo version, drop-in replacement for the_author().
 */
function carmelia_the_author( $post_id = null ) {
	echo esc_html( carmelia_get_author_name( $post_id ) );
}
