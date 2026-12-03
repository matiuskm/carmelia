(function () {
	'use strict';

	var chips = document.querySelectorAll( '.jadwal-retret .chip' );
	var scheduleRoot = document.getElementById( 'jadwal-retret-schedule' );
	var emptyState = document.getElementById( 'jadwalEmptyState' );
	var contactCards = document.querySelectorAll( '#jadwalContactGrid .contact-card' );

	if ( ! chips.length || ! scheduleRoot ) {
		return;
	}

	function applyFilter( loc ) {
		chips.forEach( function ( chip ) {
			chip.classList.toggle( 'is-active', chip.dataset.loc === loc );
		} );

		var anyVisible = false;
		scheduleRoot.querySelectorAll( '.month-group' ).forEach( function ( group ) {
			var monthHasVisible = false;
			group.querySelectorAll( '.retreat' ).forEach( function ( row ) {
				var show = loc === 'all' || row.dataset.loc === loc;
				row.hidden = ! show;
				if ( show ) {
					monthHasVisible = true;
					anyVisible = true;
				}
			} );
			group.style.display = monthHasVisible ? '' : 'none';
		} );

		if ( emptyState ) {
			emptyState.classList.toggle( 'is-visible', ! anyVisible );
		}

		contactCards.forEach( function ( card ) {
			card.hidden = loc !== 'all' && card.dataset.loc !== loc;
		} );
	}

	chips.forEach( function ( chip ) {
		chip.addEventListener( 'click', function () {
			applyFilter( chip.dataset.loc );
		} );
	} );
})();
