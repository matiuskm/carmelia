<?php
/**
 * Reusable article card. Expects the loop to be set up (uses the_post() data).
 * Pass $args['featured'] = true for the large featured layout.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

$carmelia_featured = ! empty( $args['featured'] );
$card_size = $carmelia_featured ? 'carmelia-featured' : 'carmelia-card';
?>
<article <?php post_class( $carmelia_featured ? 'article-card article-card-featured' : 'article-card' ); ?>>
	<a class="article-card-media" href="<?php the_permalink(); ?>">
		<?php if ( has_post_thumbnail() ) : ?>
			<?php the_post_thumbnail( $card_size ); ?>
		<?php else : ?>
			<span class="article-card-media-placeholder" aria-hidden="true">
				<?php
				// Tanpa gambar unggulan: pakai logo dari Site Identity, salib kalau logo belum diset.
				echo has_custom_logo()
					? wp_get_attachment_image( get_theme_mod( 'custom_logo' ), 'medium', false, array( 'class' => 'article-card-placeholder-logo' ) ) // phpcs:ignore
					: '&#10013;';
				?>
			</span>
		<?php endif; ?>
	</a>
	<div class="article-card-body">
		<?php echo carmelia_category_badge(); // phpcs:ignore ?>
		<h3 class="article-card-title">
			<a href="<?php the_permalink(); ?>"><?php the_title(); ?></a>
		</h3>
		<?php if ( $carmelia_featured ) : ?>
			<div class="article-card-excerpt"><?php the_excerpt(); ?></div>
		<?php endif; ?>
		<div class="article-card-meta">
			<span class="article-card-author"><?php carmelia_the_author(); ?></span>
			<span class="article-card-dot" aria-hidden="true">&middot;</span>
			<span class="article-card-time"><?php echo esc_html( carmelia_reading_time() ); ?></span>
		</div>
	</div>
</article>
