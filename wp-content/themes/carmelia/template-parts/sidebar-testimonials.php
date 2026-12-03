<?php
/**
 * Sidebar: testimonials (CPT "testimonial").
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

$carmelia_testimonials = new WP_Query( array(
	'post_type'      => 'testimonial',
	'posts_per_page' => 3,
	'no_found_rows'  => true,
) );

if ( ! $carmelia_testimonials->have_posts() ) {
	return;
}
?>
<div class="sidebar-widget">
	<h3 class="sidebar-widget-title"><?php esc_html_e( 'Testimonials', 'carmelia' ); ?></h3>
	<div class="testimonial-list">
		<?php while ( $carmelia_testimonials->have_posts() ) : $carmelia_testimonials->the_post(); ?>
			<blockquote class="testimonial-item">
				<p class="testimonial-quote">&ldquo;<?php echo esc_html( wp_strip_all_tags( get_the_content() ) ); ?>&rdquo;</p>
				<footer class="testimonial-author">
					&mdash; <?php the_title(); ?>
					<?php $role = get_post_meta( get_the_ID(), 'author_role', true ); ?>
					<?php if ( $role ) : ?>
						<span class="testimonial-role"><?php echo esc_html( $role ); ?></span>
					<?php endif; ?>
				</footer>
			</blockquote>
		<?php endwhile; ?>
	</div>
</div>
<?php wp_reset_postdata(); ?>
