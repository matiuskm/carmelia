<?php
/**
 * Sidebar: category list with post counts.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

$carmelia_categories = get_categories( array(
	'hide_empty' => true,
	'pad_counts' => true,
) );

if ( empty( $carmelia_categories ) ) {
	return;
}

// Sort by (padded) count desc — 'orderby=count' in get_categories() sorts
// by the raw pre-pad count, which would misorder parent categories whose
// count only shows up after padding with child counts.
usort( $carmelia_categories, static function ( $a, $b ) {
	return $b->count <=> $a->count;
} );

$carmelia_categories = array_slice( $carmelia_categories, 0, 6 );
?>
<div class="sidebar-widget">
	<h3 class="sidebar-widget-title"><?php esc_html_e( 'Categories', 'carmelia' ); ?></h3>
	<ul class="category-list">
		<?php foreach ( $carmelia_categories as $cat ) : ?>
			<li class="category-list-item">
				<a href="<?php echo esc_url( get_category_link( $cat->term_id ) ); ?>">
					<span class="category-list-name"><?php echo esc_html( $cat->name ); ?></span>
					<span class="category-list-count"><?php echo esc_html( $cat->count ); ?></span>
				</a>
			</li>
		<?php endforeach; ?>
	</ul>
</div>
