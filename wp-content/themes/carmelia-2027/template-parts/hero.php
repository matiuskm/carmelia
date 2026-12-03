<?php
/**
 * Hero beranda. Semua teks bisa diubah di Appearance > Customize > Hero Section.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

// Baris 1 normal, baris berikutnya miring berwarna perunggu.
$carmelia_title_lines = preg_split( '/\R/', trim( get_theme_mod( 'carmelia_hero_title', "Dalam Keheningan,\nMenemukan Kehadiran." ) ), 2 );
?>
<section class="hero">
	<div class="container hero-grid">
		<div class="hero-copy">
			<p class="hero-eyebrow"><?php echo esc_html( get_theme_mod( 'carmelia_hero_eyebrow', __( 'Oase Doa & Kontemplasi', 'carmelia' ) ) ); ?></p>
			<h1 class="hero-title">
				<?php echo esc_html( $carmelia_title_lines[0] ); ?>
				<?php if ( ! empty( $carmelia_title_lines[1] ) ) : ?>
					<br /><em><?php echo esc_html( $carmelia_title_lines[1] ); ?></em>
				<?php endif; ?>
			</h1>
			<p class="hero-subtitle"><?php echo esc_html( get_theme_mod( 'carmelia_hero_subtitle', __( 'Ruang peziarahan batin bersama keluarga Karmel: artikel pembinaan iman, renungan harian, dan pendalaman doa kontemplatif.', 'carmelia' ) ) ); ?></p>
			<div class="hero-actions">
				<a href="<?php echo esc_url( carmelia_resolve_link( get_theme_mod( 'carmelia_hero_btn1_url', '/daily-reflections' ) ) ); ?>" class="btn btn-primary">
					<?php echo esc_html( get_theme_mod( 'carmelia_hero_btn1_label', __( 'Renungan Hari Ini', 'carmelia' ) ) ); ?>
				</a>
				<a href="<?php echo esc_url( carmelia_resolve_link( get_theme_mod( 'carmelia_hero_btn2_url', '/articles' ) ) ); ?>" class="btn btn-outline">
					<?php echo esc_html( get_theme_mod( 'carmelia_hero_btn2_label', __( 'Jelajahi Artikel', 'carmelia' ) ) ); ?>
				</a>
			</div>
			<?php $carmelia_verse = get_theme_mod( 'carmelia_hero_verse', 'Dalam keheningan dan pengharapan terletak kekuatanmu. — Yes 30:15' ); ?>
			<?php if ( $carmelia_verse ) : ?>
				<p class="hero-verse"><?php echo esc_html( $carmelia_verse ); ?></p>
			<?php endif; ?>
		</div>

		<div class="hero-arch-wrap" aria-hidden="true">
			<div class="hero-arch">
				<div class="hero-arch-inner">
					<span class="hero-arch-motto"><?php echo esc_html( get_theme_mod( 'carmelia_hero_motto', 'Vivit Dominus in cuius conspectu sto' ) ); ?></span>
					<svg class="hero-arch-icon" viewBox="0 0 100 130" fill="none" stroke="currentColor" stroke-width="1.2">
						<path d="M15 120V50C15 30.67 30.67 15 50 15C69.33 15 85 30.67 85 50V120" />
						<path d="M25 120V52C25 38.19 36.19 27 50 27C63.81 27 75 38.19 75 52V120" stroke-opacity=".5" />
						<line x1="50" y1="44" x2="50" y2="92" />
						<line x1="36" y1="60" x2="64" y2="60" />
						<circle cx="50" cy="36" r="3" fill="currentColor" fill-opacity=".3" />
					</svg>
					<div>
						<p class="hero-arch-quote">&ldquo;<?php echo esc_html( get_theme_mod( 'carmelia_hero_quote', 'Allah saja sudah cukup.' ) ); ?>&rdquo;</p>
						<p class="hero-arch-by"><?php echo esc_html( get_theme_mod( 'carmelia_hero_quote_by', 'Sta. Teresa dari Avila' ) ); ?></p>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
