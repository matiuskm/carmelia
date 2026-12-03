<?php
/**
 * Lightweight SEO meta output: description, canonical URL, Open Graph and
 * Twitter Card tags. WordPress core only outputs the <title> tag on its
 * own (see add_theme_support('title-tag') in functions.php) — everything
 * here fills the rest without needing an SEO plugin.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

/**
 * Plain-text description for the current view: post excerpt/content for
 * a single post or page, term description for an archive, otherwise the
 * site tagline.
 */
function carmelia_seo_description() {
	if ( is_singular() ) {
		$post_id = get_the_ID();
		$text    = has_excerpt( $post_id ) ? get_the_excerpt( $post_id ) : wp_strip_all_tags( get_post_field( 'post_content', $post_id ) );
	} elseif ( is_category() || is_tag() || is_tax() ) {
		$text = term_description();
	} else {
		$text = get_bloginfo( 'description' );
	}

	$text = wp_strip_all_tags( (string) $text );
	$text = preg_replace( '/\s+/', ' ', trim( $text ) );

	if ( '' === $text ) {
		$text = get_bloginfo( 'description' );
	}

	if ( mb_strlen( $text ) > 155 ) {
		$text = mb_substr( $text, 0, 154 ) . '…';
	}

	return $text;
}

/**
 * Title for the current view, matching what wp_title/the_title would show
 * (used for og:title / twitter:title, kept separate from the <title> tag
 * itself so we're not fighting core's title-tag output).
 */
function carmelia_seo_title() {
	if ( is_singular() ) {
		return get_the_title();
	}
	if ( is_category() || is_tag() || is_tax() ) {
		return single_term_title( '', false );
	}
	if ( is_search() ) {
		/* translators: %s = search query */
		return sprintf( __( 'Hasil pencarian: %s', 'carmelia' ), get_search_query() );
	}
	return get_bloginfo( 'name' );
}

/**
 * Featured image URL for the current view, or the custom logo as a
 * fallback so social previews never show up blank.
 */
function carmelia_seo_image_url() {
	if ( is_singular() && has_post_thumbnail() ) {
		return get_the_post_thumbnail_url( get_the_ID(), 'carmelia-featured' );
	}
	if ( has_custom_logo() ) {
		$logo_id = get_theme_mod( 'custom_logo' );
		$src     = wp_get_attachment_image_src( $logo_id, 'full' );
		if ( $src ) {
			return $src[0];
		}
	}
	return '';
}

/**
 * Current URL, used for canonical + og:url. wp_get_canonical_url() only
 * covers singular posts/pages, so archives/search/pagination fall back
 * to the matched request path off the main $wp object.
 */
function carmelia_seo_current_url() {
	if ( is_singular() ) {
		$canonical = wp_get_canonical_url();
		if ( $canonical ) {
			return $canonical;
		}
	}

	global $wp;
	return home_url( add_query_arg( array(), $wp->request ) );
}

function carmelia_output_seo_meta() {
	if ( is_admin() ) {
		return;
	}

	$description = carmelia_seo_description();
	$title       = carmelia_seo_title();
	$image       = carmelia_seo_image_url();
	$url         = carmelia_seo_current_url();
	$site_name   = get_bloginfo( 'name' );
	$og_type     = is_singular( 'post' ) ? 'article' : 'website';

	echo "\n<!-- Carmelia SEO meta -->\n";

	if ( $description ) {
		printf( '<meta name="description" content="%s" />' . "\n", esc_attr( $description ) );
	}
	printf( '<link rel="canonical" href="%s" />' . "\n", esc_url( $url ) );

	printf( '<meta property="og:type" content="%s" />' . "\n", esc_attr( $og_type ) );
	printf( '<meta property="og:title" content="%s" />' . "\n", esc_attr( $title ) );
	if ( $description ) {
		printf( '<meta property="og:description" content="%s" />' . "\n", esc_attr( $description ) );
	}
	printf( '<meta property="og:url" content="%s" />' . "\n", esc_url( $url ) );
	printf( '<meta property="og:site_name" content="%s" />' . "\n", esc_attr( $site_name ) );
	if ( $image ) {
		printf( '<meta property="og:image" content="%s" />' . "\n", esc_url( $image ) );
	}

	printf( '<meta name="twitter:card" content="%s" />' . "\n", $image ? 'summary_large_image' : 'summary' );
	printf( '<meta name="twitter:title" content="%s" />' . "\n", esc_attr( $title ) );
	if ( $description ) {
		printf( '<meta name="twitter:description" content="%s" />' . "\n", esc_attr( $description ) );
	}
	if ( $image ) {
		printf( '<meta name="twitter:image" content="%s" />' . "\n", esc_url( $image ) );
	}
}
add_action( 'wp_head', 'carmelia_output_seo_meta', 1 );
