(() => {
	const header = document.querySelector('[data-sticky-header]');
	const button = document.querySelector('.menu-toggle');
	const menu = document.getElementById('primary-menu');
	const nav = header?.querySelector('.primary-navigation');
	const mobile = window.matchMedia('(max-width: 48rem)');
	const desktopCompaction = header?.getAttribute('data-sticky-header') === 'desktop';
	const canCompact = () => header && !(desktopCompaction && mobile.matches);
	let compact = false;
	let scheduled = false;
	const branches = [];
	nav?.classList?.add('has-submenu-controls');
	nav?.querySelectorAll('.menu-item-has-children').forEach((item, index) => {
		const submenu = item.querySelector(':scope > .sub-menu');
		const link = item.querySelector(':scope > a');
		if (!submenu || !link) return;
		const toggle = document.createElement('button');
		toggle.type = 'button';
		toggle.className = 'submenu-toggle';
		toggle.textContent = '⌄';
		submenu.id ||= `primary-submenu-${index}`;
		toggle.setAttribute('aria-controls', submenu.id);
		toggle.setAttribute('aria-label', nav.dataset.submenuLabel.replace('%s', link.textContent.trim()));
		const close = () => { toggle.setAttribute('aria-expanded', 'false'); submenu.hidden = true; };
		const open = () => {
			toggle.setAttribute('aria-expanded', 'true'); submenu.hidden = false;
			if (!mobile.matches && submenu.getBoundingClientRect && submenu.style) {
				submenu.style.setProperty('--submenu-shift', '0px');
				const rect = submenu.getBoundingClientRect();
				const shift = rect.left < 8 ? 8 - rect.left : rect.right > window.innerWidth - 8 ? window.innerWidth - 8 - rect.right : 0;
				submenu.style.setProperty('--submenu-shift', `${shift}px`);
			}
		};
		toggle.addEventListener('click', () => {
			if (toggle.getAttribute('aria-expanded') === 'true') close(); else open();
		});
		item.addEventListener('pointerenter', (event) => { if (!mobile.matches && event.pointerType !== 'touch') open(); });
		item.addEventListener('pointerleave', () => { if (!mobile.matches && !item.contains?.(document.activeElement)) close(); });
		item.addEventListener('focusin', (event) => { if (!mobile.matches && event.target === link) open(); });
		item.addEventListener('focusout', (event) => { if (!item.contains?.(event.relatedTarget)) close(); });
		item.addEventListener('keydown', (event) => {
			if (event.key !== 'Escape' || submenu.hidden) return;
			event.stopPropagation();
			close();
			toggle.focus();
		});
		link.after(toggle);
		branches.push(close);
		close();
	});
	const collapsible = () => mobile.matches;
	const setOpen = (open) => {
		if (!button || !menu || !nav) return;
		button.setAttribute('aria-expanded', String(open));
		nav.hidden = collapsible() && !open;
		menu.hidden = nav.hidden;
		if (!open) branches.forEach((close) => close());
	};
	const sync = () => {
		if (button) button.hidden = !collapsible();
		setOpen(false);
	};
	button?.addEventListener('click', () => setOpen(button.getAttribute('aria-expanded') !== 'true'));
	document.addEventListener('keydown', (event) => {
		if (event.key === 'Escape' && collapsible() && button?.getAttribute('aria-expanded') === 'true') {
			setOpen(false);
			button.focus();
		}
	});
	const update = () => {
		scheduled = false;
		if (!canCompact() || header.contains(document.activeElement)) return;
		// Separate enter/exit thresholds avoid flicker when the header shrinks.
		const next = compact ? window.scrollY > 32 : window.scrollY > 256;
		if (next === compact) return;
		compact = next;
		header.classList.toggle('is-compact', compact);
		sync();
	};
	const schedule = () => {
		if (scheduled || !canCompact()) return;
		scheduled = true;
		window.requestAnimationFrame(update);
	};
	const syncCompaction = () => {
		if (canCompact()) {
			window.addEventListener('scroll', schedule, { passive: true });
			schedule();
		} else {
			window.removeEventListener('scroll', schedule);
		}
	};
	header?.addEventListener('focusout', schedule);
	if (header && 'ResizeObserver' in window) {
		new ResizeObserver(([entry]) => {
			document.documentElement.style.setProperty('--sticky-header-height', `${entry.target.getBoundingClientRect().height}px`);
		}).observe(header);
	}
	mobile.addEventListener('change', () => {
		sync();
		syncCompaction();
	});
	sync();
	syncCompaction();
})();
