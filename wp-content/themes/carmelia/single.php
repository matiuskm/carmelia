<?php
/**
 * Single post template.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();
?>
<section class="content-area">
	<div class="container content-area-grid">
		<div class="content-main">
			<?php while ( have_posts() ) : the_post(); ?>
				<article <?php post_class( 'single-article' ); ?>>
					<header class="single-article-header">
						<?php echo carmelia_category_badge(); // phpcs:ignore ?>
						<h1 class="single-article-title"><?php the_title(); ?></h1>
						<div class="single-article-meta">
							<span class="single-article-author"><?php carmelia_the_author(); ?></span>
							<span class="article-card-dot" aria-hidden="true">&middot;</span>
							<span class="single-article-date"><?php echo esc_html( get_the_date() ); ?></span>
							<span class="article-card-dot" aria-hidden="true">&middot;</span>
							<span class="single-article-time"><?php echo esc_html( carmelia_reading_time() ); ?></span>
						</div>
					</header>

					<?php if ( has_post_thumbnail() ) : ?>
						<div class="single-article-media">
							<?php the_post_thumbnail( 'carmelia-featured' ); ?>
						</div>
					<?php endif; ?>

					<div class="single-article-content">
						<?php the_content(); ?>
					</div>

					<?php
					// Many articles imported from Joomla carry <!--nextpage--> markers
					// (Joomla's own "Page Break" plugin, translated on import). Without
					// this, the_content() above only ever shows page 1 -- the rest exists
					// in post_content but has no link to reach it. wp_link_pages() is a
					// no-op when a post has no page breaks, so this is safe to always call.
					add_filter( 'wp_link_pages_link', 'carmelia_mark_current_page_link', 10, 2 );
					wp_link_pages( array(
						'before'      => '<nav class="pagination single-article-pagination" aria-label="' . esc_attr__( 'Halaman artikel', 'carmelia' ) . '"><div class="nav-links">',
						'after'       => '</div></nav>',
						'link_before' => '<span class="page-numbers">',
						'link_after'  => '</span>',
					) );
					remove_filter( 'wp_link_pages_link', 'carmelia_mark_current_page_link', 10 );
					?>
				</article>

				<?php if ( comments_open() || get_comments_number() ) : ?>
					<div class="single-article-comments">
						<?php comments_template(); ?>
					</div>
				<?php endif; ?>
			<?php endwhile; ?>
		</div>
		<?php get_sidebar(); ?>
	</div>
</section>
<?php get_footer(); ?>
