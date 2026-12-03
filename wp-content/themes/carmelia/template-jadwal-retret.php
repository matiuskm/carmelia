<?php
/**
 * Template Name: Jadwal Retret
 *
 * Assign this to a Page (e.g. "Jadwal Retret") in the block editor's
 * Page Attributes panel. Content is pulled live from the "Jadwal Retret"
 * CPT and "Lokasi Retret" taxonomy — the page's own editor content (if
 * any) is shown as an intro paragraph above the schedule.
 */
if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

get_header();

$groups    = carmelia_get_jadwal_retret_groups();
$locations = get_terms( array( 'taxonomy' => 'lokasi_retret', 'hide_empty' => false ) );
if ( is_wp_error( $locations ) ) {
	$locations = array();
}
?>
<section class="content-area jadwal-retret">
	<div class="container">
		<?php while ( have_posts() ) : the_post(); ?>
			<header class="jadwal-retret-header">
				<h1 class="single-page-title"><?php the_title(); ?></h1>
				<?php if ( get_the_content() ) : ?>
					<div class="jadwal-retret-intro"><?php the_content(); ?></div>
				<?php endif; ?>
			</header>
		<?php endwhile; ?>

		<?php if ( ! empty( $locations ) ) : ?>
			<div class="filter-bar">
				<div class="filter-row">
					<span class="filter-label"><?php esc_html_e( 'Lokasi', 'carmelia' ); ?></span>
					<button class="chip is-active" data-loc="all" type="button"><?php esc_html_e( 'Semua Lokasi', 'carmelia' ); ?></button>
					<?php foreach ( $locations as $loc ) : ?>
						<button class="chip" data-loc="<?php echo esc_attr( $loc->slug ); ?>" type="button"><span class="dot"></span><?php echo esc_html( $loc->name ); ?></button>
					<?php endforeach; ?>
				</div>
			</div>
		<?php endif; ?>

		<div id="jadwal-retret-schedule">
			<?php if ( empty( $groups ) ) : ?>
				<p class="empty-state is-visible"><?php esc_html_e( 'Belum ada jadwal retret yang ditambahkan.', 'carmelia' ); ?></p>
			<?php else : ?>
				<?php foreach ( $groups as $group ) : ?>
					<div class="month-group">
						<div class="month-head">
							<h2><?php echo esc_html( $group['label'] ); ?></h2>
							<div class="rule"></div>
							<span class="count">
								<?php
								/* translators: %d = number of retreats in this month */
								echo esc_html( sprintf( _n( '%d jadwal', '%d jadwal', count( $group['entries'] ), 'carmelia' ), count( $group['entries'] ) ) );
								?>
							</span>
						</div>
						<div class="retreat-list">
							<?php
							foreach ( $group['entries'] as $entry ) :
								$overlap_with = null;
								foreach ( $group['entries'] as $other ) {
									if ( $other['id'] === $entry['id'] || $other['loc_slug'] === $entry['loc_slug'] ) {
										continue;
									}
									if ( carmelia_retret_overlaps( $entry, $other ) ) {
										$overlap_with = $other;
										break;
									}
								}
								?>
								<div class="retreat" data-loc="<?php echo esc_attr( $entry['loc_slug'] ); ?>">
									<div class="retreat-date"><?php echo esc_html( $entry['range_label'] ); ?><small><?php echo esc_html( $group['label'] ); ?></small></div>
									<div class="retreat-body">
										<p class="retreat-title"><?php echo esc_html( $entry['title'] ); ?></p>
										<?php if ( $overlap_with ) : ?>
											<span class="overlap-flag">●
												<?php
												/* translators: %s = the other location's name */
												echo esc_html( sprintf( __( 'bersamaan dengan %s', 'carmelia' ), $overlap_with['loc_name'] ) );
												?>
											</span>
										<?php endif; ?>
									</div>
									<span class="loc-tag" data-loc="<?php echo esc_attr( $entry['loc_slug'] ); ?>"><?php echo esc_html( $entry['loc_name'] ); ?></span>
								</div>
							<?php endforeach; ?>
						</div>
					</div>
				<?php endforeach; ?>
			<?php endif; ?>
		</div>
		<p class="empty-state" id="jadwalEmptyState"><?php esc_html_e( 'Tidak ada jadwal retret untuk lokasi ini.', 'carmelia' ); ?></p>

		<?php if ( ! empty( $locations ) ) : ?>
			<footer class="contact jadwal-retret-contact">
				<h2 class="contact-head"><?php esc_html_e( 'Info & Pendaftaran', 'carmelia' ); ?></h2>
				<p class="contact-lede"><?php esc_html_e( 'Hubungi resepsionis lokasi yang kamu tuju — kontak beda tiap lokasi.', 'carmelia' ); ?></p>
				<div class="contact-grid" id="jadwalContactGrid">
					<?php
					foreach ( $locations as $loc ) :
						$person = get_term_meta( $loc->term_id, 'contact_person', true );
						$phone  = get_term_meta( $loc->term_id, 'phone', true );
						$wa     = get_term_meta( $loc->term_id, 'whatsapp', true );
						$email  = get_term_meta( $loc->term_id, 'email', true );
						if ( ! $person && ! $phone && ! $wa && ! $email ) {
							continue;
						}
						?>
						<div class="contact-card" data-loc="<?php echo esc_attr( $loc->slug ); ?>">
							<span class="contact-card-loc"><span class="dot"></span><?php echo esc_html( $loc->name ); ?></span>
							<dl>
								<?php if ( $person ) : ?>
									<dt><?php esc_html_e( 'Kontak', 'carmelia' ); ?></dt>
									<dd><?php echo esc_html( $person ); ?></dd>
								<?php endif; ?>
								<?php if ( $phone ) : ?>
									<dt><?php esc_html_e( 'Telepon', 'carmelia' ); ?></dt>
									<dd><a href="tel:<?php echo esc_attr( preg_replace( '/[\s-]/', '', $phone ) ); ?>"><?php echo esc_html( $phone ); ?></a></dd>
								<?php endif; ?>
								<?php if ( $wa ) : ?>
									<dt><?php esc_html_e( 'WhatsApp', 'carmelia' ); ?></dt>
									<dd><a href="tel:<?php echo esc_attr( preg_replace( '/[\s-]/', '', $wa ) ); ?>"><?php echo esc_html( $wa ); ?></a></dd>
								<?php endif; ?>
								<?php if ( $email ) : ?>
									<dt><?php esc_html_e( 'Email', 'carmelia' ); ?></dt>
									<dd><a href="mailto:<?php echo esc_attr( $email ); ?>"><?php echo esc_html( $email ); ?></a></dd>
								<?php endif; ?>
							</dl>
						</div>
					<?php endforeach; ?>
				</div>
			</footer>
		<?php endif; ?>
	</div>
</section>
<?php get_footer(); ?>
