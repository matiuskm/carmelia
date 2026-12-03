(function () {
	'use strict';

	var toggle = document.querySelector( '.nav-toggle' );
	var mobileNav = document.getElementById( 'mobile-nav' );

	if ( ! toggle || ! mobileNav ) {
		return;
	}

	toggle.addEventListener( 'click', function () {
		var isOpen = mobileNav.classList.toggle( 'is-open' );
		toggle.setAttribute( 'aria-expanded', isOpen ? 'true' : 'false' );
	} );

	// Mobile submenus start collapsed (see main.css); tapping a parent item's
	// link would otherwise navigate away before its children are ever seen,
	// so give each one a dedicated toggle button instead.
	var submenuParents = mobileNav.querySelectorAll( '.menu-item-has-children' );
	submenuParents.forEach( function ( parent ) {
		var link = parent.querySelector( ':scope > a' );
		if ( ! link ) {
			return;
		}

		var button = document.createElement( 'button' );
		button.type = 'button';
		button.className = 'mobile-submenu-toggle';
		button.setAttribute( 'aria-expanded', 'false' );
		button.innerHTML = '<span class="screen-reader-text">Toggle submenu</span>';
		link.insertAdjacentElement( 'afterend', button );

		button.addEventListener( 'click', function () {
			var isExpanded = parent.classList.toggle( 'is-submenu-open' );
			button.setAttribute( 'aria-expanded', isExpanded ? 'true' : 'false' );
		} );
	} );

	// Konten naik pelan saat masuk layar. Kelas "js" dipasang di sini, jadi tanpa JS semuanya tetap tampak.
	document.documentElement.classList.add( 'js' );
	var reveals = document.querySelectorAll( '.reveal' );
	if ( 'IntersectionObserver' in window ) {
		var io = new IntersectionObserver( function ( entries ) {
			entries.forEach( function ( e ) {
				if ( e.isIntersecting ) {
					e.target.classList.add( 'is-visible' );
					io.unobserve( e.target );
				}
			} );
		}, { rootMargin: '0px 0px -14% 0px' } ); // = start 'top 86%' di konsep
		reveals.forEach( function ( el ) { io.observe( el ); } );
	} else {
		reveals.forEach( function ( el ) { el.classList.add( 'is-visible' ); } );
	}

	// Garis progres baca di artikel.
	var bar = document.getElementById( 'reading-progress' );
	if ( bar ) {
		window.addEventListener( 'scroll', function () {
			var h = document.documentElement.scrollHeight - window.innerHeight;
			bar.style.width = ( h > 0 ? Math.min( 100, ( window.scrollY / h ) * 100 ) : 0 ) + '%';
		}, { passive: true } );
	}

	// Tombol salin (nomor rekening donasi).
	document.querySelectorAll( '[data-copy]' ).forEach( function ( btn ) {
		btn.addEventListener( 'click', function () {
			var label = btn.textContent;
			navigator.clipboard.writeText( btn.dataset.copy ).then( function () {
				btn.textContent = btn.dataset.done;
				setTimeout( function () { btn.textContent = label; }, 2000 );
			} );
		} );
	} );

	// Popup beranda: klik di luar kotak (backdrop) atau tombol X menutup; Esc sudah bawaan <dialog>.
	var popup = document.querySelector( '.carmelia-popup' );
	if ( popup && popup.showModal ) {
		popup.addEventListener( 'click', function ( e ) {
			if ( e.target === popup || e.target.closest( '.carmelia-popup-close' ) ) {
				popup.close();
			}
		} );
		// Sekali per sesi tab; kuncinya URL gambar, jadi gambar baru dari admin tampil lagi.
		var seen = '';
		var src = popup.querySelector( 'img' ).src;
		try {
			seen = sessionStorage.getItem( 'carmelia_popup' );
			sessionStorage.setItem( 'carmelia_popup', src );
		} catch ( err ) {} // storage diblokir: tampilkan saja.
		if ( seen !== src ) {
			popup.showModal();
		}
	}

	// Prayer form: block double-submits, and drop ?prayer_sent so a shared/bookmarked URL doesn't re-toast.
	var prayerForm = document.querySelector( '.prayer-form' );
	if ( prayerForm ) {
		prayerForm.addEventListener( 'submit', function () {
			var btn = prayerForm.querySelector( '[type="submit"]' );
			if ( btn ) {
				btn.disabled = true;
			}
		} );
	}
	if ( /[?&]prayer_sent=/.test( location.search ) ) {
		var clean = new URL( location.href );
		clean.searchParams.delete( 'prayer_sent' );
		history.replaceState( null, '', clean );
	}
})();
