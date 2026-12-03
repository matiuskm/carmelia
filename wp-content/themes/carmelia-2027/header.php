<?php
/**
 * Header template.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}
?><!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
	<meta charset="<?php bloginfo( 'charset' ); ?>" />
	<meta name="viewport" content="width=device-width, initial-scale=1" />
	<?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>

<?php if ( is_singular( 'post' ) ) : ?><div id="reading-progress"></div><?php endif; ?>

<a class="skip-link screen-reader-text" href="#main-content"><?php esc_html_e( 'Skip to content', 'carmelia' ); ?></a>

<header class="site-header">
	<div class="container site-header-inner">
		<div class="site-branding">
			<a href="<?php echo esc_url( home_url( '/' ) ); ?>" class="site-logo" rel="home">
				<?php carmelia_logo_mark(); ?>
				<span class="site-logo-text">
					<span class="site-logo-name"><?php bloginfo( 'name' ); ?></span>
					<?php $tagline = get_bloginfo( 'description' ); ?>
					<?php if ( $tagline ) : ?>
						<span class="site-logo-tagline"><?php echo esc_html( $tagline ); ?></span>
					<?php endif; ?>
				</span>
			</a>
		</div>

		<nav class="primary-nav" aria-label="<?php esc_attr_e( 'Primary', 'carmelia' ); ?>">
			<?php
			if ( has_nav_menu( 'primary' ) ) {
				wp_nav_menu( array(
					'theme_location' => 'primary',
					'container'      => false,
					'menu_class'     => 'nav-menu',
				) );
			} else {
				carmelia_primary_menu_fallback();
			}
			?>
		</nav>

		<div class="site-header-cta">
			<a class="btn btn-outline" href="<?php echo esc_url( carmelia_prayer_url() ); ?>"><?php esc_html_e( 'Prayer Request', 'carmelia' ); ?></a>
			<button class="nav-toggle" type="button" aria-expanded="false" aria-controls="mobile-nav">
				<span class="screen-reader-text"><?php esc_html_e( 'Menu', 'carmelia' ); ?></span>
				<span class="nav-toggle-bar"></span>
			</button>
		</div>
	</div>

	<nav id="mobile-nav" class="mobile-nav" aria-label="<?php esc_attr_e( 'Mobile', 'carmelia' ); ?>">
		<?php
		if ( has_nav_menu( 'primary' ) ) {
			wp_nav_menu( array(
				'theme_location' => 'primary',
				'container'      => false,
				'menu_class'     => 'nav-menu',
			) );
		} else {
			carmelia_primary_menu_fallback();
		}
		?>
	</nav>
</header>

<main id="main-content" class="site-main">
