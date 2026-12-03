<?php
/**
 * Fallback blog loop.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();
?>
<section class="content-area">
	<div class="container content-area-grid">
		<div class="content-main">
			<h1 class="section-heading"><?php esc_html_e( 'Articles', 'carmelia' ); ?></h1>
			<?php if ( have_posts() ) : ?>
				<div class="article-grid">
					<?php while ( have_posts() ) : the_post(); ?>
						<?php get_template_part( 'template-parts/article-card' ); ?>
					<?php endwhile; ?>
				</div>
				<?php the_posts_pagination( array( 'prev_text' => __( 'Newer', 'carmelia' ), 'next_text' => __( 'Older', 'carmelia' ) ) ); ?>
			<?php else : ?>
				<p class="empty-state"><?php esc_html_e( 'Belum ada artikel.', 'carmelia' ); ?></p>
			<?php endif; ?>
		</div>
		<?php get_sidebar(); ?>
	</div>
</section>
<?php get_footer(); ?>
