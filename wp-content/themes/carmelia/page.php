<?php
/**
 * Static page template (About Us, Donations, Contact, ...).
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();
?>
<section class="content-area">
	<div class="container content-area-narrow">
		<?php while ( have_posts() ) : the_post(); ?>
			<article <?php post_class( 'single-page' ); ?>>
				<header class="single-page-header">
					<h1 class="single-page-title"><?php the_title(); ?></h1>
				</header>

				<?php if ( has_post_thumbnail() ) : ?>
					<div class="single-page-media">
						<?php the_post_thumbnail( 'carmelia-featured' ); ?>
					</div>
				<?php endif; ?>

				<div class="single-page-content">
					<?php the_content(); ?>
				</div>
			</article>
		<?php endwhile; ?>
	</div>
</section>
<?php get_footer(); ?>
