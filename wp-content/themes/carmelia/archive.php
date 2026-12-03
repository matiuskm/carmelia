<?php
/**
 * Archive template (also used as fallback for category.php).
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();
?>
<section class="content-area">
	<div class="container content-area-grid">
		<div class="content-main">
			<h1 class="section-heading"><?php the_archive_title(); ?></h1>
			<?php the_archive_description( '<div class="archive-description">', '</div>' ); ?>

			<?php if ( have_posts() ) : ?>
				<div class="article-grid">
					<?php while ( have_posts() ) : the_post(); ?>
						<?php get_template_part( 'template-parts/article-card' ); ?>
					<?php endwhile; ?>
				</div>
				<?php the_posts_pagination( array( 'prev_text' => __( 'Newer', 'carmelia' ), 'next_text' => __( 'Older', 'carmelia' ) ) ); ?>
			<?php else : ?>
				<p class="empty-state"><?php esc_html_e( 'Belum ada artikel dalam kategori ini.', 'carmelia' ); ?></p>
			<?php endif; ?>
		</div>
		<?php get_sidebar(); ?>
	</div>
</section>
<?php get_footer(); ?>
