<?php
/**
 * Sidebar: top 5 most-read posts, ranked.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

$carmelia_most_read = carmelia_get_most_read( 5 );

if ( ! $carmelia_most_read->have_posts() ) {
	return;
}
?>
<div class="sidebar-widget">
	<h3 class="sidebar-widget-title"><?php esc_html_e( 'Most Read', 'carmelia' ); ?></h3>
	<ol class="most-read-list">
		<?php $carmelia_rank = 1; ?>
		<?php while ( $carmelia_most_read->have_posts() ) : $carmelia_most_read->the_post(); ?>
			<li class="most-read-item">
				<span class="most-read-rank"><?php echo esc_html( str_pad( $carmelia_rank, 2, '0', STR_PAD_LEFT ) ); ?></span>
				<a href="<?php the_permalink(); ?>" class="most-read-title"><?php the_title(); ?></a>
			</li>
			<?php $carmelia_rank++; ?>
		<?php endwhile; ?>
	</ol>
</div>
<?php wp_reset_postdata(); ?>
