<?php
/**
 * Hero section for the homepage.
 * Everything here (copy, button links, text color, background image) is
 * editable via Appearance > Customize > Hero Section / Header Image —
 * no template edits needed for content changes.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

$carmelia_hero_class = 'hero';
$carmelia_hero_styles = array();

if ( has_header_image() ) {
	$carmelia_hero_class .= ' hero-has-image';
	$carmelia_hero_styles[] = 'background-image:url(' . esc_url( get_header_image() ) . ')';
}

$carmelia_hero_color = get_theme_mod( 'carmelia_hero_text_color', '#fbf6ee' );
if ( $carmelia_hero_color ) {
	$carmelia_hero_styles[] = '--hero-foreground:' . esc_attr( $carmelia_hero_color );
}

$carmelia_overlay_color = get_theme_mod( 'carmelia_hero_overlay_color', '#2e2015' );
if ( $carmelia_overlay_color ) {
	$carmelia_hero_styles[] = '--hero-overlay-color:' . esc_attr( $carmelia_overlay_color );
}

$carmelia_overlay_opacity = get_theme_mod( 'carmelia_hero_overlay_opacity', 70 );
$carmelia_hero_styles[] = '--hero-overlay-opacity:' . esc_attr( max( 0, min( 100, (int) $carmelia_overlay_opacity ) ) / 100 );

?>
<section class="<?php echo esc_attr( $carmelia_hero_class ); ?>"<?php echo $carmelia_hero_styles ? ' style="' . esc_attr( implode( ';', $carmelia_hero_styles ) ) . '"' : ''; ?>>
	<div class="hero-overlay"></div>
	<div class="container hero-inner">
		<p class="hero-eyebrow"><?php echo esc_html( get_theme_mod( 'carmelia_hero_eyebrow', __( 'Carmel of St. Elijah', 'carmelia' ) ) ); ?></p>
		<h1 class="hero-title"><?php echo esc_html( get_theme_mod( 'carmelia_hero_title', __( '5.000+ Artikel & Renungan Harian untuk Menemani Perjalanan Imanmu', 'carmelia' ) ) ); ?></h1>
		<p class="hero-subtitle"><?php echo esc_html( get_theme_mod( 'carmelia_hero_subtitle', __( 'Membaca iman Katolik dengan tenang dan mendalam, bersama spiritualitas Karmel.', 'carmelia' ) ) ); ?></p>
		<div class="hero-actions">
			<a href="<?php echo esc_url( carmelia_resolve_link( get_theme_mod( 'carmelia_hero_btn1_url', '/daily-reflections' ) ) ); ?>" class="btn btn-primary">
				<?php echo esc_html( get_theme_mod( 'carmelia_hero_btn1_label', __( "Today's Reflection", 'carmelia' ) ) ); ?>
			</a>
			<a href="<?php echo esc_url( carmelia_resolve_link( get_theme_mod( 'carmelia_hero_btn2_url', '/articles' ) ) ); ?>" class="btn btn-outline-light">
				<?php echo esc_html( get_theme_mod( 'carmelia_hero_btn2_label', __( 'Explore Articles', 'carmelia' ) ) ); ?>
			</a>
		</div>
	</div>
</section>
