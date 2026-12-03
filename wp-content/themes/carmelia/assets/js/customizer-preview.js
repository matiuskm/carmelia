( function ( wp ) {
	'use strict';

	if ( ! wp || ! wp.customize ) {
		return;
	}

	wp.customize( 'carmelia_hero_eyebrow', function ( value ) {
		value.bind( function ( to ) {
			document.querySelectorAll( '.hero-eyebrow' ).forEach( function ( el ) {
				el.textContent = to;
			} );
		} );
	} );

	wp.customize( 'carmelia_hero_title', function ( value ) {
		value.bind( function ( to ) {
			document.querySelectorAll( '.hero-title' ).forEach( function ( el ) {
				el.textContent = to;
			} );
		} );
	} );

	wp.customize( 'carmelia_hero_subtitle', function ( value ) {
		value.bind( function ( to ) {
			document.querySelectorAll( '.hero-subtitle' ).forEach( function ( el ) {
				el.textContent = to;
			} );
		} );
	} );

	wp.customize( 'carmelia_hero_text_color', function ( value ) {
		value.bind( function ( to ) {
			document.querySelectorAll( '.hero' ).forEach( function ( el ) {
				el.style.setProperty( '--hero-foreground', to );
			} );
		} );
	} );

	wp.customize( 'carmelia_hero_overlay_color', function ( value ) {
		value.bind( function ( to ) {
			document.querySelectorAll( '.hero' ).forEach( function ( el ) {
				el.style.setProperty( '--hero-overlay-color', to );
			} );
		} );
	} );

	wp.customize( 'carmelia_hero_overlay_opacity', function ( value ) {
		value.bind( function ( to ) {
			document.querySelectorAll( '.hero' ).forEach( function ( el ) {
				el.style.setProperty( '--hero-overlay-opacity', ( Number( to ) || 0 ) / 100 );
			} );
		} );
	} );

	wp.customize( 'carmelia_footer_tagline', function ( value ) {
		value.bind( function ( to ) {
			var el = document.querySelector( '.footer-tagline' );
			if ( el ) {
				el.textContent = to;
			}
		} );
	} );

	wp.customize( 'carmelia_footer_col1_title', function ( value ) {
		value.bind( function ( to ) {
			var el = document.querySelector( '.footer-col:nth-of-type(1) .footer-col-title' );
			if ( el ) {
				el.textContent = to;
			}
		} );
	} );

	wp.customize( 'carmelia_footer_col2_title', function ( value ) {
		value.bind( function ( to ) {
			var el = document.querySelector( '.footer-col:nth-of-type(2) .footer-col-title' );
			if ( el ) {
				el.textContent = to;
			}
		} );
	} );

	wp.customize( 'carmelia_footer_col3_title', function ( value ) {
		value.bind( function ( to ) {
			var el = document.querySelector( '.footer-col:nth-of-type(3) .footer-col-title' );
			if ( el ) {
				el.textContent = to;
			}
		} );
	} );

	wp.customize( 'carmelia_footer_copyright', function ( value ) {
		value.bind( function ( to ) {
			var el = document.querySelector( '.footer-copyright-suffix' );
			if ( el ) {
				el.textContent = to;
			}
		} );
	} );

	wp.customize( 'carmelia_footer_bg_color', function ( value ) {
		value.bind( function ( to ) {
			var el = document.querySelector( '.site-footer' );
			if ( el ) {
				el.style.setProperty( '--footer-background', to );
			}
		} );
	} );

	wp.customize( 'carmelia_footer_text_color', function ( value ) {
		value.bind( function ( to ) {
			var el = document.querySelector( '.site-footer' );
			if ( el ) {
				el.style.setProperty( '--footer-foreground', to );
			}
		} );
	} );

	[ 1, 2, 3 ].forEach( function ( n ) {
		wp.customize( 'carmelia_promo' + n + '_title', function ( value ) {
			value.bind( function ( to ) {
				var el = document.querySelector( '.promo-card-' + n + ' .promo-card-title' );
				if ( el ) {
					el.textContent = to;
				}
			} );
		} );

		wp.customize( 'carmelia_promo' + n + '_desc', function ( value ) {
			value.bind( function ( to ) {
				var el = document.querySelector( '.promo-card-' + n + ' .promo-card-desc' );
				if ( el ) {
					el.textContent = to;
				}
			} );
		} );
	} );
} )( window.wp );
