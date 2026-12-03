<?php
/**
 * Simple per-session post view counter (no plugin/analytics dependency).
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

function carmelia_track_view() {
	if ( ! is_single() || is_admin() ) {
		return;
	}

	$post_id = get_queried_object_id();
	if ( ! $post_id ) {
		return;
	}

	$cookie_name = 'carmelia_viewed_' . $post_id;
	if ( isset( $_COOKIE[ $cookie_name ] ) ) {
		return;
	}

	$count = (int) get_post_meta( $post_id, '_view_count', true );
	update_post_meta( $post_id, '_view_count', $count + 1 );

	if ( ! headers_sent() ) {
		setcookie( $cookie_name, '1', time() + DAY_IN_SECONDS, COOKIEPATH ?: '/', COOKIE_DOMAIN );
	}
}
add_action( 'wp_head', 'carmelia_track_view' );

/**
 * Query the top N most-read posts.
 */
function carmelia_get_most_read( $count = 5 ) {
	return new WP_Query( array(
		'post_type'      => 'post',
		'posts_per_page' => $count,
		'meta_key'       => '_view_count',
		'orderby'        => 'meta_value_num',
		'order'          => 'DESC',
		'no_found_rows'  => true,
	) );
}
