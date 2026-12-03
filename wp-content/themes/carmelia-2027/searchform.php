<?php
/**
 * Search form template.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}
?>
<form role="search" method="get" class="search-form" action="<?php echo esc_url( home_url( '/' ) ); ?>">
	<label class="screen-reader-text" for="s"><?php esc_html_e( 'Search for:', 'carmelia' ); ?></label>
	<input type="search" id="s" name="s" placeholder="<?php esc_attr_e( 'Cari artikel&hellip;', 'carmelia' ); ?>" value="<?php echo get_search_query() ? esc_attr( get_search_query() ) : ''; ?>" />
	<button type="submit" class="btn btn-primary"><?php esc_html_e( 'Search', 'carmelia' ); ?></button>
</form>
