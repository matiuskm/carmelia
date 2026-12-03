<?php
/**
 * 404 template.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();
?>
<section class="content-area">
	<div class="container content-area-narrow error-404-content">
		<p class="hero-eyebrow"><?php esc_html_e( '404', 'carmelia' ); ?></p>
		<h1 class="section-heading"><?php esc_html_e( 'Halaman Tidak Ditemukan', 'carmelia' ); ?></h1>
		<p><?php esc_html_e( 'Halaman yang Anda cari mungkin telah dipindahkan atau tidak lagi tersedia.', 'carmelia' ); ?></p>
		<a class="btn btn-primary" href="<?php echo esc_url( home_url( '/' ) ); ?>"><?php esc_html_e( 'Kembali ke Beranda', 'carmelia' ); ?></a>

		<?php get_search_form(); ?>
	</div>
</section>
<?php get_footer(); ?>
