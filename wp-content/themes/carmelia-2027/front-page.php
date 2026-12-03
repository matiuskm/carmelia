<?php
/**
 * Beranda: hero, tiga pilar, renungan, artikel, lalu intensi doa + retret + donasi.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();

get_template_part( 'template-parts/hero' );
?>

<section id="pilar" class="home-section reveal">
	<div class="container">
		<header class="section-head">
			<p class="section-eyebrow"><?php esc_html_e( 'Tiga Pilar Peziarahan', 'carmelia' ); ?></p>
			<h2><?php esc_html_e( 'Menimba Kekuatan dari Sumber yang Tenang', 'carmelia' ); ?></h2>
		</header>
		<?php get_template_part( 'template-parts/promo-cards' ); ?>
	</div>
</section>

<?php
// Renungan: tulisan terbaru di kategori "renungan" (slug), kalau kategorinya ada.
$carmelia_renungan = null;
$carmelia_cat      = get_category_by_slug( 'renungan' );
if ( $carmelia_cat ) {
	$carmelia_renungan = get_posts( array( 'numberposts' => 1, 'category' => $carmelia_cat->term_id ) );
}
if ( $carmelia_renungan ) :
	$post = $carmelia_renungan[0]; // phpcs:ignore WordPress.WP.GlobalVariablesOverride
	setup_postdata( $post );
	?>
	<section id="renungan" class="home-section home-section-tint reveal">
		<div class="container container-narrow">
			<article class="reflection-card">
				<p class="section-eyebrow"><?php esc_html_e( 'Renungan Harian', 'carmelia' ); ?></p>
				<h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
				<div class="reflection-excerpt"><?php the_excerpt(); ?></div>
				<div class="reflection-foot">
					<span><?php echo esc_html( carmelia_reading_time() ); ?></span>
					<a href="<?php the_permalink(); ?>"><?php esc_html_e( 'Baca selengkapnya', 'carmelia' ); ?> &rarr;</a>
				</div>
			</article>
		</div>
	</section>
	<?php
	wp_reset_postdata();
endif;

$carmelia_posts = new WP_Query( array(
	'post_type'           => 'post',
	'posts_per_page'      => 6,
	'ignore_sticky_posts' => true,
	'no_found_rows'       => true,
) );

$carmelia_cats = get_categories( array( 'hide_empty' => true, 'pad_counts' => true ) );
usort( $carmelia_cats, static function ( $a, $b ) {
	return $b->count <=> $a->count;
} );
$carmelia_cats = array_slice( $carmelia_cats, 0, 5 );
?>

<section id="artikel" class="home-section reveal">
	<div class="container">
		<header class="section-head">
			<p class="section-eyebrow"><?php esc_html_e( 'Arsip Tulisan', 'carmelia' ); ?></p>
			<h2><?php esc_html_e( 'Bacaan Pilihan untuk Pendalaman Iman', 'carmelia' ); ?></h2>
		</header>

		<?php if ( $carmelia_cats ) : ?>
			<nav class="filter-pills" aria-label="<?php esc_attr_e( 'Kategori', 'carmelia' ); ?>">
				<?php foreach ( $carmelia_cats as $carmelia_c ) : ?>
					<a href="<?php echo esc_url( get_category_link( $carmelia_c->term_id ) ); ?>"><?php echo esc_html( $carmelia_c->name ); ?></a>
				<?php endforeach; ?>
			</nav>
		<?php endif; ?>

		<?php if ( $carmelia_posts->have_posts() ) : ?>
			<div class="article-grid article-grid-3">
				<?php while ( $carmelia_posts->have_posts() ) : $carmelia_posts->the_post(); ?>
					<?php get_template_part( 'template-parts/article-card' ); ?>
				<?php endwhile; ?>
			</div>
		<?php else : ?>
			<p class="empty-state"><?php esc_html_e( 'Belum ada artikel.', 'carmelia' ); ?></p>
		<?php endif; ?>
		<?php wp_reset_postdata(); ?>
	</div>
</section>

<?php
// Dua retret terdekat yang belum lewat.
$carmelia_upcoming = array();
$carmelia_today    = new DateTime( 'today', wp_timezone() );
foreach ( carmelia_get_jadwal_retret_groups() as $carmelia_group ) {
	foreach ( $carmelia_group['entries'] as $carmelia_e ) {
		if ( $carmelia_e['end'] >= $carmelia_today ) {
			$carmelia_upcoming[] = $carmelia_e;
		}
	}
}
$carmelia_upcoming = array_slice( $carmelia_upcoming, 0, 2 );

$carmelia_jadwal_page = get_pages( array( 'meta_key' => '_wp_page_template', 'meta_value' => 'template-jadwal-retret.php', 'number' => 1 ) );
$carmelia_jadwal_url  = $carmelia_jadwal_page ? get_permalink( $carmelia_jadwal_page[0] ) : home_url( '/jadwal-retret/' );

$carmelia_account = get_theme_mod( 'carmelia_donation_account', '' );
?>

<section class="home-section home-section-tint reveal">
	<div class="container prayer-grid">
		<div id="prayer-request" class="panel">
			<p class="section-eyebrow"><?php esc_html_e( 'Persekutuan Doa', 'carmelia' ); ?></p>
			<h2><?php esc_html_e( 'Kirim Intensi Doa', 'carmelia' ); ?></h2>
			<p class="panel-desc"><?php esc_html_e( 'Setiap permohonan doa yang masuk akan disertakan dalam doa komunitas Karmel. Kerahasiaan intensi Anda dijaga.', 'carmelia' ); ?></p>
			<?php carmelia_prayer_form(); ?>
		</div>

		<div class="side-stack">
			<?php if ( $carmelia_upcoming ) : ?>
				<div class="panel">
					<p class="section-eyebrow"><?php esc_html_e( 'Jadwal Retret', 'carmelia' ); ?></p>
					<ul class="retret-list">
						<?php foreach ( $carmelia_upcoming as $carmelia_e ) : ?>
							<li>
								<div>
									<strong><?php echo esc_html( $carmelia_e['title'] ); ?></strong>
									<span><?php echo esc_html( $carmelia_e['loc_name'] ); ?></span>
								</div>
								<time><?php echo esc_html( $carmelia_e['range_label'] ); ?></time>
							</li>
						<?php endforeach; ?>
					</ul>
					<a class="text-link" href="<?php echo esc_url( $carmelia_jadwal_url ); ?>"><?php esc_html_e( 'Lihat jadwal lengkap', 'carmelia' ); ?> &rarr;</a>
				</div>
			<?php endif; ?>

			<?php if ( $carmelia_account ) : ?>
				<div class="panel panel-dark">
					<p class="section-eyebrow"><?php esc_html_e( 'Dukungan Karya', 'carmelia' ); ?></p>
					<h3><?php echo esc_html( get_theme_mod( 'carmelia_donation_title', 'Menopang Pelayanan Pewartaan & Rumah Doa' ) ); ?></h3>
					<p><?php echo esc_html( get_theme_mod( 'carmelia_donation_desc', '' ) ); ?></p>
					<button type="button" class="btn btn-primary" data-copy="<?php echo esc_attr( $carmelia_account ); ?>" data-done="<?php esc_attr_e( 'Tersalin ✓', 'carmelia' ); ?>"><?php esc_html_e( 'Salin No. Rekening Donasi', 'carmelia' ); ?></button>
				</div>
			<?php endif; ?>
		</div>
	</div>
</section>

<?php get_footer(); ?>
