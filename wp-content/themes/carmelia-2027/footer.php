<?php
/**
 * Footer template.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}
$carmelia_footer_styles = array(
	'--footer-background:' . esc_attr( get_theme_mod( 'carmelia_footer_bg_color', '#F3EFE8' ) ),
	'--footer-foreground:' . esc_attr( get_theme_mod( 'carmelia_footer_text_color', '#1E1C1A' ) ),
);
?>
</main><!-- .site-main -->

<footer class="site-footer" style="<?php echo esc_attr( implode( ';', $carmelia_footer_styles ) ); ?>">
	<div class="container footer-inner">
		<div class="footer-about">
			<a href="<?php echo esc_url( home_url( '/' ) ); ?>" class="site-logo footer-logo">
				<?php carmelia_logo_mark(); ?>
				<span class="site-logo-name"><?php bloginfo( 'name' ); ?></span>
			</a>
			<p class="footer-tagline">
				<?php echo esc_html( get_theme_mod( 'carmelia_footer_tagline', __( 'Menggali kekayaan iman Katolik melalui pengajaran, renungan, dan spiritualitas Karmel sejak 2008.', 'carmelia' ) ) ); ?>
			</p>
		</div>

		<div class="footer-col">
			<h4 class="footer-col-title"><?php echo esc_html( get_theme_mod( 'carmelia_footer_col1_title', __( 'Content', 'carmelia' ) ) ); ?></h4>
			<?php
			if ( has_nav_menu( 'footer-content' ) ) {
				wp_nav_menu( array(
					'theme_location' => 'footer-content',
					'container'      => false,
					'menu_class'     => 'footer-menu',
				) );
			} else {
				echo '<ul class="footer-menu"><li><a href="' . esc_url( home_url( '/articles' ) ) . '">' . esc_html__( 'Articles', 'carmelia' ) . '</a></li><li><a href="' . esc_url( home_url( '/daily-reflections' ) ) . '">' . esc_html__( 'Daily Reflections', 'carmelia' ) . '</a></li><li><a href="' . esc_url( home_url( '/video' ) ) . '">' . esc_html__( 'Video', 'carmelia' ) . '</a></li></ul>';
			}
			?>
		</div>

		<div class="footer-col">
			<h4 class="footer-col-title"><?php echo esc_html( get_theme_mod( 'carmelia_footer_col2_title', __( 'About', 'carmelia' ) ) ); ?></h4>
			<?php
			if ( has_nav_menu( 'footer-about' ) ) {
				wp_nav_menu( array(
					'theme_location' => 'footer-about',
					'container'      => false,
					'menu_class'     => 'footer-menu',
				) );
			} else {
				echo '<ul class="footer-menu"><li><a href="' . esc_url( home_url( '/about-us' ) ) . '">' . esc_html__( 'About Us', 'carmelia' ) . '</a></li><li><a href="' . esc_url( home_url( '/contact' ) ) . '">' . esc_html__( 'Contact', 'carmelia' ) . '</a></li></ul>';
			}
			?>
		</div>

		<div class="footer-col">
			<h4 class="footer-col-title"><?php echo esc_html( get_theme_mod( 'carmelia_footer_col3_title', __( 'Services', 'carmelia' ) ) ); ?></h4>
			<?php
			if ( has_nav_menu( 'footer-services' ) ) {
				wp_nav_menu( array(
					'theme_location' => 'footer-services',
					'container'      => false,
					'menu_class'     => 'footer-menu',
				) );
			} else {
				echo '<ul class="footer-menu"><li><a href="' . esc_url( carmelia_prayer_url() ) . '">' . esc_html__( 'Prayer Requests', 'carmelia' ) . '</a></li><li><a href="' . esc_url( home_url( '/donations' ) ) . '">' . esc_html__( 'Donations', 'carmelia' ) . '</a></li></ul>';
			}
			?>
		</div>
	</div>

	<div class="container footer-bottom">
		<p class="footer-copyright">&copy; <?php echo esc_html( gmdate( 'Y' ) ); ?> <?php bloginfo( 'name' ); ?>. <span class="footer-copyright-suffix"><?php echo esc_html( get_theme_mod( 'carmelia_footer_copyright', __( 'All rights reserved.', 'carmelia' ) ) ); ?></span></p>
		<?php if ( get_theme_mod( 'carmelia_footer_credit', true ) ) : ?>
			<p class="footer-credit">
				<?php esc_html_e( 'Dirancang & dibangun oleh', 'carmelia' ); ?>
				<a href="https://www.zarvenio.id/?utm_source=carmelia&amp;utm_medium=footer&amp;utm_campaign=credit" target="_blank" rel="noopener"><strong>ZARVENIO</strong></a>
				<a class="footer-credit-cta" href="https://www.zarvenio.id/?utm_source=carmelia&amp;utm_medium=footer&amp;utm_campaign=cta" target="_blank" rel="noopener"><?php esc_html_e( 'Butuh website seperti ini?', 'carmelia' ); ?></a>
			</p>
		<?php endif; ?>
	</div>
</footer>

<?php wp_footer(); ?>
</body>
</html>
