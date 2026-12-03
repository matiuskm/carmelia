<?php
/**
 * Sidebar: prayer intention submission form.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}
?>
<div id="prayer-request" class="sidebar-widget sidebar-widget-prayer">
	<h3 class="sidebar-widget-title"><?php esc_html_e( 'Submit a Prayer Intention', 'carmelia' ); ?></h3>
	<p class="sidebar-widget-desc"><?php esc_html_e( 'Kami dan komunitas Karmel akan mendoakan intensimu.', 'carmelia' ); ?></p>
	<?php carmelia_prayer_form(); ?>
</div>
