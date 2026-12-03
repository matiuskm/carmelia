<?php
/**
 * Theme Customizer: makes hero copy + text color editable from
 * Appearance > Customize > Hero Section, instead of hardcoding in templates.
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

function carmelia_customize_register( $wp_customize ) {

	$wp_customize->add_section( 'carmelia_hero_section', array(
		'title'    => __( 'Hero Section', 'carmelia' ),
		'priority' => 30,
	) );

	// Eyebrow.
	$wp_customize->add_setting( 'carmelia_hero_eyebrow', array(
		'default'           => __( 'Oase Doa & Kontemplasi', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( 'carmelia_hero_eyebrow', array(
		'label'   => __( 'Eyebrow text', 'carmelia' ),
		'section' => 'carmelia_hero_section',
		'type'    => 'text',
	) );

	// Title.
	$wp_customize->add_setting( 'carmelia_hero_title', array(
		'default'           => "Dalam Keheningan,\nMenemukan Kehadiran.",
		'sanitize_callback' => 'sanitize_textarea_field',
	) );
	$wp_customize->add_control( 'carmelia_hero_title', array(
		'label'       => __( 'Headline', 'carmelia' ),
		'description' => __( 'Baris ke-2 dan seterusnya tampil miring berwarna perunggu.', 'carmelia' ),
		'section' => 'carmelia_hero_section',
		'type'    => 'textarea',
	) );

	// Subtitle.
	$wp_customize->add_setting( 'carmelia_hero_subtitle', array(
		'default'           => __( 'Ruang peziarahan batin bersama keluarga Karmel: artikel pembinaan iman, renungan harian, dan pendalaman doa kontemplatif.', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( 'carmelia_hero_subtitle', array(
		'label'   => __( 'Subtitle', 'carmelia' ),
		'section' => 'carmelia_hero_section',
		'type'    => 'textarea',
	) );

	// Button 1.
	$wp_customize->add_setting( 'carmelia_hero_btn1_label', array(
		'default'           => __( 'Renungan Hari Ini', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
	) );
	$wp_customize->add_control( 'carmelia_hero_btn1_label', array(
		'label'   => __( 'Button 1 label', 'carmelia' ),
		'section' => 'carmelia_hero_section',
		'type'    => 'text',
	) );
	$wp_customize->add_setting( 'carmelia_hero_btn1_url', array(
		'default'           => '/daily-reflections',
		'sanitize_callback' => 'sanitize_text_field',
	) );
	$wp_customize->add_control( 'carmelia_hero_btn1_url', array(
		'label'   => __( 'Button 1 link', 'carmelia' ),
		'section' => 'carmelia_hero_section',
		'type'    => 'text',
	) );

	// Button 2.
	$wp_customize->add_setting( 'carmelia_hero_btn2_label', array(
		'default'           => __( 'Jelajahi Artikel', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
	) );
	$wp_customize->add_control( 'carmelia_hero_btn2_label', array(
		'label'   => __( 'Button 2 label', 'carmelia' ),
		'section' => 'carmelia_hero_section',
		'type'    => 'text',
	) );
	$wp_customize->add_setting( 'carmelia_hero_btn2_url', array(
		'default'           => '/articles',
		'sanitize_callback' => 'sanitize_text_field',
	) );
	$wp_customize->add_control( 'carmelia_hero_btn2_url', array(
		'label'   => __( 'Button 2 link', 'carmelia' ),
		'section' => 'carmelia_hero_section',
		'type'    => 'text',
	) );

	// Kutipan di kartu lengkung & ayat di bawah tombol hero.
	foreach ( array(
		'carmelia_hero_motto'    => array( __( 'Motto di atas kartu lengkung', 'carmelia' ), 'Vivit Dominus in cuius conspectu sto' ),
		'carmelia_hero_quote'    => array( __( 'Kutipan di kartu lengkung', 'carmelia' ), 'Allah saja sudah cukup.' ),
		'carmelia_hero_quote_by' => array( __( 'Sumber kutipan', 'carmelia' ), 'Sta. Teresa dari Avila' ),
		'carmelia_hero_verse'    => array( __( 'Ayat di bawah tombol', 'carmelia' ), 'Dalam keheningan dan pengharapan terletak kekuatanmu. — Yes 30:15' ),
	) as $id => $def ) {
		$wp_customize->add_setting( $id, array( 'default' => $def[1], 'sanitize_callback' => 'sanitize_text_field' ) );
		$wp_customize->add_control( $id, array( 'label' => $def[0], 'section' => 'carmelia_hero_section', 'type' => 'text' ) );
	}

	/**
	 * Footer.
	 */
	$wp_customize->add_section( 'carmelia_footer_section', array(
		'title'    => __( 'Footer', 'carmelia' ),
		'priority' => 31,
	) );

	$wp_customize->add_setting( 'carmelia_footer_tagline', array(
		'default'           => __( 'Menggali kekayaan iman Katolik melalui pengajaran, renungan, dan spiritualitas Karmel sejak 2008.', 'carmelia' ),
		'sanitize_callback' => 'sanitize_textarea_field',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( 'carmelia_footer_tagline', array(
		'label'   => __( 'About/tagline text', 'carmelia' ),
		'section' => 'carmelia_footer_section',
		'type'    => 'textarea',
	) );

	$wp_customize->add_setting( 'carmelia_footer_col1_title', array(
		'default'           => __( 'Content', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( 'carmelia_footer_col1_title', array(
		'label'   => __( 'Column 1 title', 'carmelia' ),
		'section' => 'carmelia_footer_section',
		'type'    => 'text',
	) );

	$wp_customize->add_setting( 'carmelia_footer_col2_title', array(
		'default'           => __( 'About', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( 'carmelia_footer_col2_title', array(
		'label'   => __( 'Column 2 title', 'carmelia' ),
		'section' => 'carmelia_footer_section',
		'type'    => 'text',
	) );

	$wp_customize->add_setting( 'carmelia_footer_col3_title', array(
		'default'           => __( 'Services', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( 'carmelia_footer_col3_title', array(
		'label'   => __( 'Column 3 title', 'carmelia' ),
		'section' => 'carmelia_footer_section',
		'type'    => 'text',
	) );

	$wp_customize->add_setting( 'carmelia_footer_copyright', array(
		'default'           => __( 'All rights reserved.', 'carmelia' ),
		'sanitize_callback' => 'sanitize_text_field',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( 'carmelia_footer_copyright', array(
		'label'       => __( 'Copyright text', 'carmelia' ),
		'description' => __( 'Tampil setelah simbol copyright, tahun, dan nama situs.', 'carmelia' ),
		'section'     => 'carmelia_footer_section',
		'type'        => 'text',
	) );

	$wp_customize->add_setting( 'carmelia_footer_credit', array(
		'default'           => true,
		'sanitize_callback' => 'rest_sanitize_boolean',
	) );
	$wp_customize->add_control( 'carmelia_footer_credit', array(
		'label'   => __( 'Tampilkan kredit pembuat website', 'carmelia' ),
		'section' => 'carmelia_footer_section',
		'type'    => 'checkbox',
	) );

	$wp_customize->add_setting( 'carmelia_footer_bg_color', array(
		'default'           => '#F3EFE8',
		'sanitize_callback' => 'sanitize_hex_color',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( new WP_Customize_Color_Control( $wp_customize, 'carmelia_footer_bg_color', array(
		'label'   => __( 'Background color', 'carmelia' ),
		'section' => 'carmelia_footer_section',
	) ) );

	$wp_customize->add_setting( 'carmelia_footer_text_color', array(
		'default'           => '#1E1C1A',
		'sanitize_callback' => 'sanitize_hex_color',
		'transport'         => 'postMessage',
	) );
	$wp_customize->add_control( new WP_Customize_Color_Control( $wp_customize, 'carmelia_footer_text_color', array(
		'label'   => __( 'Text color', 'carmelia' ),
		'section' => 'carmelia_footer_section',
	) ) );

	/**
	 * Prayer Requests.
	 */
	$wp_customize->add_section( 'carmelia_prayer_section', array(
		'title'    => __( 'Prayer Requests', 'carmelia' ),
		'priority' => 32,
	) );

	$wp_customize->add_setting( 'carmelia_prayer_notify_email', array(
		'default'           => get_option( 'admin_email' ),
		'sanitize_callback' => 'sanitize_email',
	) );
	$wp_customize->add_control( 'carmelia_prayer_notify_email', array(
		'label'       => __( 'Notification email', 'carmelia' ),
		'description' => __( 'Intensi doa baru dari form website dikirim ke alamat ini — terpisah dari Administration Email di Settings > General.', 'carmelia' ),
		'section'     => 'carmelia_prayer_section',
		'type'        => 'email',
	) );

	/**
	 * Popup beranda.
	 */
	$wp_customize->add_section( 'carmelia_popup_section', array(
		'title'    => __( 'Popup Beranda', 'carmelia' ),
		'priority' => 33,
	) );

	$wp_customize->add_setting( 'carmelia_popup_enabled', array(
		'default'           => false,
		'sanitize_callback' => 'rest_sanitize_boolean',
	) );
	$wp_customize->add_control( 'carmelia_popup_enabled', array(
		'label'   => __( 'Aktifkan popup', 'carmelia' ),
		'section' => 'carmelia_popup_section',
		'type'    => 'checkbox',
	) );

	$wp_customize->add_setting( 'carmelia_popup_image', array( 'sanitize_callback' => 'esc_url_raw' ) );
	$wp_customize->add_control( new WP_Customize_Image_Control( $wp_customize, 'carmelia_popup_image', array(
		'label'   => __( 'Gambar popup', 'carmelia' ),
		'section' => 'carmelia_popup_section',
	) ) );

	$wp_customize->add_setting( 'carmelia_popup_link', array( 'sanitize_callback' => 'esc_url_raw' ) );
	$wp_customize->add_control( 'carmelia_popup_link', array(
		'label'       => __( 'Link tujuan saat gambar diklik', 'carmelia' ),
		'description' => __( 'Kosongkan jika gambar tidak perlu bisa diklik.', 'carmelia' ),
		'section'     => 'carmelia_popup_section',
		'type'        => 'url',
	) );

	foreach ( array(
		'start' => __( 'Mulai tampil (tanggal)', 'carmelia' ),
		'end'   => __( 'Berhenti tampil (tanggal, termasuk hari itu)', 'carmelia' ),
	) as $key => $label ) {
		$wp_customize->add_setting( "carmelia_popup_{$key}", array(
			'sanitize_callback' => function ( $v ) {
				return preg_match( '/^\d{4}-\d{2}-\d{2}$/', (string) $v ) ? $v : '';
			},
		) );
		$wp_customize->add_control( "carmelia_popup_{$key}", array(
			'label'       => $label,
			'description' => __( 'Kosongkan = tanpa batas.', 'carmelia' ),
			'section'     => 'carmelia_popup_section',
			'type'        => 'date',
		) );
	}

	/**
	 * Donasi.
	 */
	$wp_customize->add_section( 'carmelia_donation_section', array(
		'title'    => __( 'Donasi', 'carmelia' ),
		'priority' => 34,
	) );
	foreach ( array(
		'title'   => array( __( 'Judul', 'carmelia' ), 'Menopang Pelayanan Pewartaan & Rumah Doa', 'text' ),
		'desc'    => array( __( 'Deskripsi', 'carmelia' ), 'Partisipasi kasih Anda membantu keberlangsungan portal pembinaan iman Carmelia serta karya sosial dan pembinaan panggilan Karmel.', 'textarea' ),
		'account' => array( __( 'Nomor rekening (disalin saat tombol diklik)', 'carmelia' ), '', 'text' ),
	) as $key => $def ) {
		$wp_customize->add_setting( "carmelia_donation_{$key}", array( 'default' => $def[1], 'sanitize_callback' => 'sanitize_textarea_field' ) );
		$wp_customize->add_control( "carmelia_donation_{$key}", array( 'label' => $def[0], 'description' => 'account' === $key ? __( 'Kosong = kartu donasi disembunyikan.', 'carmelia' ) : '', 'section' => 'carmelia_donation_section', 'type' => $def[2] ) );
	}

	/**
	 * Promo cards (Daily Reflections / Teaching Videos / Prayer Requests).
	 */
	$wp_customize->add_section( 'carmelia_promo_section', array(
		'title'    => __( 'Promo Cards', 'carmelia' ),
		'priority' => 29,
	) );

	$carmelia_promo_defaults = carmelia_promo_cards_defaults();

	foreach ( $carmelia_promo_defaults as $i => $card ) {
		$n = $i + 1;

		$wp_customize->add_setting( "carmelia_promo{$n}_title", array(
			'default'           => $card['title'],
			'sanitize_callback' => 'sanitize_text_field',
			'transport'         => 'postMessage',
		) );
		$wp_customize->add_control( "carmelia_promo{$n}_title", array(
			/* translators: %d = card number (1-3) */
			'label'   => sprintf( __( 'Card %d: Title', 'carmelia' ), $n ),
			'section' => 'carmelia_promo_section',
			'type'    => 'text',
		) );

		$wp_customize->add_setting( "carmelia_promo{$n}_desc", array(
			'default'           => $card['desc'],
			'sanitize_callback' => 'sanitize_text_field',
			'transport'         => 'postMessage',
		) );
		$wp_customize->add_control( "carmelia_promo{$n}_desc", array(
			/* translators: %d = card number (1-3) */
			'label'   => sprintf( __( 'Card %d: Description', 'carmelia' ), $n ),
			'section' => 'carmelia_promo_section',
			'type'    => 'textarea',
		) );

		$wp_customize->add_setting( "carmelia_promo{$n}_link", array(
			'default'           => $card['link'],
			'sanitize_callback' => 'sanitize_text_field',
		) );
		$wp_customize->add_control( "carmelia_promo{$n}_link", array(
			/* translators: %d = card number (1-3) */
			'label'   => sprintf( __( 'Card %d: Link', 'carmelia' ), $n ),
			'section' => 'carmelia_promo_section',
			'type'    => 'text',
		) );
	}
}
add_action( 'customize_register', 'carmelia_customize_register' );

/**
 * Live-preview support (updates text instantly in the Customizer preview
 * without a full page reload) for the postMessage-transport settings above.
 */
function carmelia_customize_preview_js() {
	wp_enqueue_script(
		'carmelia-customizer-preview',
		CARMELIA_URI . '/assets/js/customizer-preview.js',
		array( 'customize-preview' ),
		carmelia_ver( '/assets/js/customizer-preview.js' ),
		true
	);
}
add_action( 'customize_preview_init', 'carmelia_customize_preview_js' );
