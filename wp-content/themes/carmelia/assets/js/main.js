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
