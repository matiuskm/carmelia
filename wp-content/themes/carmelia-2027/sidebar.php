<?php
/**
 * Sidebar: categories, most-read, prayer form, testimonials.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}
?>
<aside class="site-sidebar">
	<?php
	get_template_part( 'template-parts/sidebar-categories' );
	get_template_part( 'template-parts/sidebar-most-read' );
	get_template_part( 'template-parts/sidebar-prayer-form' );
	get_template_part( 'template-parts/sidebar-testimonials' );
	?>
</aside>
