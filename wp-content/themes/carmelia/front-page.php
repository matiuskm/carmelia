<?php
/**
 * Homepage template.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();

get_template_part( 'template-parts/hero' );
get_template_part( 'template-parts/promo-cards' );

$carmelia_featured_query = new WP_Query( array(
	'post_type'      => 'post',
	'posts_per_page' => 1,
	'no_found_rows'  => true,
) );

$carmelia_exclude = array();
if ( $carmelia_featured_query->have_posts() ) {
	$carmelia_featured_query->the_post();
	$carmelia_exclude[] = get_the_ID();
}

$carmelia_grid_query = new WP_Query( array(
	'post_type'           => 'post',
	'posts_per_page'      => 4,
	'post__not_in'        => $carmelia_exclude,
	'ignore_sticky_posts' => true,
	'no_found_rows'       => true,
) );
?>

<section class="content-area">
	<div class="container content-area-grid">
		<div class="content-main">
			<?php if ( $carmelia_exclude ) : ?>
				<?php
				// Rewind to render the featured post card.
				$carmelia_featured_query->rewind_posts();
				$carmelia_featured_query->the_post();
				?>
				<h2 class="section-heading"><?php esc_html_e( 'Featured Article', 'carmelia' ); ?></h2>
				<?php get_template_part( 'template-parts/article-card', null, array( 'featured' => true ) ); ?>
			<?php endif; ?>

			<h2 class="section-heading"><?php esc_html_e( 'Recent Articles', 'carmelia' ); ?></h2>
			<?php if ( $carmelia_grid_query->have_posts() ) : ?>
				<div class="article-grid">
					<?php while ( $carmelia_grid_query->have_posts() ) : $carmelia_grid_query->the_post(); ?>
						<?php get_template_part( 'template-parts/article-card' ); ?>
					<?php endwhile; ?>
				</div>
			<?php else : ?>
				<p class="empty-state"><?php esc_html_e( 'Belum ada artikel. Mulai tulis artikel pertama dari WP Admin.', 'carmelia' ); ?></p>
			<?php endif; ?>
			<?php wp_reset_postdata(); ?>
		</div>

		<?php get_sidebar(); ?>
	</div>
</section>

<?php get_footer(); ?>
