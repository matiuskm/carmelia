<?php
/**
 * Three promo cards: Daily Reflections / Teaching Videos / Prayer Requests.
 * Title/description/link are editable via
 * Appearance > Customize > Promo Cards — no template edits needed.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

$carmelia_promo_defaults = carmelia_promo_cards_defaults();
?>
<section class="promo-cards">
	<div class="container promo-cards-grid">
		<?php foreach ( $carmelia_promo_defaults as $i => $carmelia_promo_default ) : ?>
			<?php
			$n     = $i + 1;
			$title = get_theme_mod( "carmelia_promo{$n}_title", $carmelia_promo_default['title'] );
			$desc  = get_theme_mod( "carmelia_promo{$n}_desc", $carmelia_promo_default['desc'] );
			$link  = get_theme_mod( "carmelia_promo{$n}_link", $carmelia_promo_default['link'] );
			?>
			<a class="promo-card promo-card-<?php echo esc_attr( $n ); ?>" href="<?php echo esc_url( carmelia_resolve_link( $link ) ); ?>">
				<span class="promo-card-icon" aria-hidden="true"><?php echo $carmelia_promo_default['icon']; // phpcs:ignore ?></span>
				<h3 class="promo-card-title"><?php echo esc_html( $title ); ?></h3>
				<p class="promo-card-desc"><?php echo esc_html( $desc ); ?></p>
			</a>
		<?php endforeach; ?>
	</div>
</section>
