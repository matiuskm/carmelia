<?php
/**
 * Carmelia theme functions.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

define( 'CARMELIA_VERSION', '2.0.0' );
define( 'CARMELIA_DIR', get_template_directory() );
define( 'CARMELIA_URI', get_template_directory_uri() );

/**
 * Versi aset = waktu ubah file, jadi browser/cache otomatis ambil CSS/JS terbaru setelah tema diperbarui.
 */
function carmelia_ver( $rel ) {
	$file = CARMELIA_DIR . $rel;
	return file_exists( $file ) ? (string) filemtime( $file ) : CARMELIA_VERSION;
}

/**
 * Sekali saja: salin pengaturan Customizer dari tema lama "carmelia" (teks hero, link, popup, footer, logo, dll.)
 * ke tema ini. Nama setting-nya sama, jadi tidak perlu isi ulang. Nilai yang sudah ada di tema ini menang.
 * Tema lama tidak diubah, jadi tetap bisa dipakai untuk rollback.
 */
function carmelia_import_old_theme_mods() {
	if ( get_option( 'carmelia_2027_mods_imported' ) ) {
		return;
	}
	$old = get_option( 'theme_mods_carmelia' );
	if ( 'carmelia' !== get_option( 'stylesheet' ) && is_array( $old ) ) {
		$key = 'theme_mods_' . get_option( 'stylesheet' );
		$new = get_option( $key );
		$new = is_array( $new ) ? $new : array();
		// Lokasi menu digabung per lokasi, supaya pemetaan otomatis WordPress tidak tertimpa.
		$locs = array_merge( (array) ( $old['nav_menu_locations'] ?? array() ), (array) ( $new['nav_menu_locations'] ?? array() ) );
		$mods = array_merge( $old, $new );
		$mods['nav_menu_locations'] = $locs;
		unset( $mods['header_image'], $mods['header_image_data'] ); // tema ini tidak punya header image
		update_option( $key, $mods );
	}
	update_option( 'carmelia_2027_mods_imported', 1 );
}
add_action( 'admin_init', 'carmelia_import_old_theme_mods' );

/**
 * Flush rewrite rules whenever this theme is activated, so pagination
 * (/page/2/, category archives, etc.) doesn't 404 on a fresh switch.
 */
function carmelia_flush_rewrite_rules() {
	flush_rewrite_rules();
}
add_action( 'after_switch_theme', 'carmelia_flush_rewrite_rules' );

/**
 * With a permalink structure like /%category%/%postname%/, a Page's own
 * pagination URL (e.g. /artikel/page/2/ for the "posts page") collides
 * with the post permastruct's built-in <!--nextpage--> pattern
 * (category/postname/page-number) — WordPress matches the post rule
 * first and 404s before it ever tries the Page rule. Moving Page rules
 * ahead of post-type rules resolves the collision without changing the
 * permalink structure.
 */
function carmelia_prioritize_page_rewrite_rules( $wp_rewrite ) {
	$page_rules = $wp_rewrite->page_rewrite_rules();
	$wp_rewrite->rules = array_merge( $page_rules, $wp_rewrite->rules );
}
add_filter( 'generate_rewrite_rules', 'carmelia_prioritize_page_rewrite_rules' );

/**
 * Theme setup.
 */
function carmelia_setup() {
	add_theme_support( 'title-tag' );
	add_theme_support( 'post-thumbnails' );
	add_theme_support( 'html5', array( 'search-form', 'comment-form', 'comment-list', 'gallery', 'caption', 'style', 'script' ) );
	add_theme_support( 'custom-logo', array(
		'height'      => 80,
		'width'       => 80,
		'flex-height' => true,
		'flex-width'  => true,
	) );
	add_theme_support( 'automatic-feed-links' );

	register_nav_menus( array(
		'primary'        => __( 'Primary Menu', 'carmelia' ),
		'footer-content'  => __( 'Footer: Content', 'carmelia' ),
		'footer-about'    => __( 'Footer: About', 'carmelia' ),
		'footer-services' => __( 'Footer: Services', 'carmelia' ),
	) );

	add_image_size( 'carmelia-hero', 1600, 900, true );
	add_image_size( 'carmelia-card', 640, 420, true );
	add_image_size( 'carmelia-featured', 900, 600, true );
}
add_action( 'after_setup_theme', 'carmelia_setup' );

/**
 * Enqueue styles & scripts.
 */
function carmelia_assets() {
	wp_enqueue_style(
		'carmelia-google-fonts',
		'https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;0,700;1,400;1,600&family=Plus+Jakarta+Sans:wght@400;500;600&display=swap',
		array(),
		null
	);
	wp_enqueue_style( 'carmelia-main', CARMELIA_URI . '/assets/css/main.css', array(), carmelia_ver( '/assets/css/main.css' ) );
	wp_enqueue_script( 'carmelia-main', CARMELIA_URI . '/assets/js/main.js', array(), carmelia_ver( '/assets/js/main.js' ), true );

	if ( is_page_template( 'template-jadwal-retret.php' ) ) {
		wp_enqueue_style( 'carmelia-jadwal-retret', CARMELIA_URI . '/assets/css/jadwal-retret.css', array( 'carmelia-main' ), carmelia_ver( '/assets/css/jadwal-retret.css' ) );
		wp_enqueue_script( 'carmelia-jadwal-retret', CARMELIA_URI . '/assets/js/jadwal-retret.js', array(), carmelia_ver( '/assets/js/jadwal-retret.js' ), true );
	}

	if ( is_singular() && comments_open() ) {
		wp_enqueue_script( 'comment-reply' );
	}
}
add_action( 'wp_enqueue_scripts', 'carmelia_assets' );

/**
 * Widget area (kept minimal; sidebar layout itself is hand-built in template-parts).
 */
function carmelia_widgets_init() {
	register_sidebar( array(
		'name'          => __( 'Footer Widgets', 'carmelia' ),
		'id'            => 'footer-widgets',
		'before_widget' => '<div class="footer-widget">',
		'after_widget'  => '</div>',
		'before_title'  => '<h4 class="footer-widget-title">',
		'after_title'   => '</h4>',
	) );
}
add_action( 'widgets_init', 'carmelia_widgets_init' );

/**
 * Estimated reading time, ~200 words per minute.
 */
function carmelia_reading_time( $post_id = null ) {
	$post_id = $post_id ? $post_id : get_the_ID();
	$content = get_post_field( 'post_content', $post_id );
	$word_count = str_word_count( wp_strip_all_tags( $content ) );
	$minutes = max( 1, (int) ceil( $word_count / 200 ) );
	/* translators: %d = number of minutes */
	return sprintf( _n( '%d menit baca', '%d menit baca', $minutes, 'carmelia' ), $minutes );
}

/**
 * Category badge/pill markup for a post.
 */
function carmelia_category_badge( $post_id = null ) {
	$post_id = $post_id ? $post_id : get_the_ID();
	$cats = get_the_category( $post_id );
	if ( empty( $cats ) ) {
		return '';
	}
	$cat = $cats[0];
	return sprintf(
		'<a href="%s" class="badge">%s</a>',
		esc_url( get_category_link( $cat->term_id ) ),
		esc_html( $cat->name )
	);
}

/**
 * Marks the current (non-link) entry from wp_link_pages() with the same
 * "current" class the archive pagination uses, so a post split by
 * <!--nextpage--> (as many Joomla-imported articles are) gets the same
 * highlighted-current-page look as /articles/page/2/ etc.
 */
function carmelia_mark_current_page_link( $link, $i ) {
	global $page;
	if ( (int) $page === (int) $i && false === strpos( $link, '<a' ) ) {
		$link = str_replace( 'class="page-numbers"', 'class="page-numbers current"', $link );
	}
	return $link;
}

/**
 * Excerpt length/more tweaks.
 */
function carmelia_excerpt_length( $length ) {
	return 24;
}
add_filter( 'excerpt_length', 'carmelia_excerpt_length' );

function carmelia_excerpt_more( $more ) {
	return '&hellip;';
}
add_filter( 'excerpt_more', 'carmelia_excerpt_more' );

/**
 * Output the logo mark: the uploaded custom logo image if set
 * (Appearance > Customize > Site Identity), otherwise a text cross icon.
 * Shared by header.php and footer.php so both stay in sync.
 */
function carmelia_logo_mark() {
	if ( has_custom_logo() ) {
		$logo_id = get_theme_mod( 'custom_logo' );
		echo '<span class="site-logo-mark site-logo-mark-image" aria-hidden="true">';
		echo wp_get_attachment_image( $logo_id, 'thumbnail', false, array( 'class' => 'custom-logo' ) );
		echo '</span>';
	} else {
		echo '<span class="site-logo-mark" aria-hidden="true">&#10013;</span>';
	}
}

/**
 * Default copy for the 3 homepage promo cards. Icons stay fixed
 * (decorative), title/description/link are editable via
 * Appearance > Customize > Promo Cards.
 */
function carmelia_promo_cards_defaults() {
	return array(
		array(
			'icon'  => '&#9788;',
			'title' => __( 'Daily Reflections', 'carmelia' ),
			'desc'  => __( 'Renungan singkat setiap hari untuk menemani doa dan permenunganmu.', 'carmelia' ),
			'link'  => '/daily-reflections',
		),
		array(
			'icon'  => '&#9654;',
			'title' => __( 'Teaching Videos', 'carmelia' ),
			'desc'  => __( 'Pengajaran spiritualitas Karmel dalam format video, langsung dari para pengajar.', 'carmelia' ),
			'link'  => '/video',
		),
		array(
			'icon'  => '&#10084;',
			'title' => __( 'Prayer Requests', 'carmelia' ),
			'desc'  => __( 'Sampaikan intensi doamu, kami akan mendoakannya bersama komunitas.', 'carmelia' ),
			'link'  => '#prayer-request',
		),
	);
}

/**
 * Resolve a Customizer-supplied link: allow either a relative path
 * ("/articles") or a full URL, without double-prefixing home_url().
 */
function carmelia_resolve_link( $url ) {
	if ( empty( $url ) ) {
		return home_url( '/' );
	}
	if ( preg_match( '#^https?://#i', $url ) ) {
		return $url;
	}
	return home_url( $url );
}

/**
 * Fallback menu when no primary menu is assigned yet.
 */
function carmelia_primary_menu_fallback() {
	echo '<ul class="nav-menu">';
	echo '<li><a href="' . esc_url( home_url( '/' ) ) . '">' . esc_html__( 'Home', 'carmelia' ) . '</a></li>';
	$pages = get_pages( array( 'sort_column' => 'menu_order' ) );
	foreach ( $pages as $page ) {
		echo '<li><a href="' . esc_url( get_permalink( $page ) ) . '">' . esc_html( $page->post_title ) . '</a></li>';
	}
	echo '</ul>';
}

/**
 * Includes.
 */
require CARMELIA_DIR . '/inc/cpt-testimonial.php';
require CARMELIA_DIR . '/inc/cpt-prayer-request.php';
require CARMELIA_DIR . '/inc/popup.php';
require CARMELIA_DIR . '/inc/cpt-retret.php';
require CARMELIA_DIR . '/inc/view-counter.php';
require CARMELIA_DIR . '/inc/customizer.php';
require CARMELIA_DIR . '/inc/author-override.php';
require CARMELIA_DIR . '/inc/seo-meta.php';
