<?php
/**
 * Popup gambar di beranda. Diatur di Appearance > Customize > Popup Beranda.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

function carmelia_render_popup() {
	$image = get_theme_mod( 'carmelia_popup_image', '' );
	if ( ! is_front_page() || ! get_theme_mod( 'carmelia_popup_enabled', false ) || ! $image ) {
		return;
	}

	// Tanggal Y-m-d sama-sama string, jadi bisa dibandingkan langsung. Kosong = tanpa batas.
	$today = wp_date( 'Y-m-d' );
	$start = get_theme_mod( 'carmelia_popup_start', '' );
	$end   = get_theme_mod( 'carmelia_popup_end', '' );
	if ( ( $start && $today < $start ) || ( $end && $today > $end ) ) {
		return;
	}

	$link = get_theme_mod( 'carmelia_popup_link', '' );
	$img  = '<img src="' . esc_url( $image ) . '" alt="">';
	?>
	<dialog class="carmelia-popup" aria-label="<?php esc_attr_e( 'Pengumuman', 'carmelia' ); ?>">
		<?php echo $link ? '<a href="' . esc_url( $link ) . '">' . $img . '</a>' : $img; // phpcs:ignore WordPress.Security.EscapeOutput ?>
		<button type="button" class="carmelia-popup-close" aria-label="<?php esc_attr_e( 'Tutup', 'carmelia' ); ?>">&times;</button>
	</dialog>
	<?php
}
add_action( 'wp_footer', 'carmelia_render_popup' );
