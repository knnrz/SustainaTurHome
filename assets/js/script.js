(function () {
  'use strict';

  /* ---------- Referências ---------- */
  const progressBar = document.getElementById('progressBar');
  const nav         = document.getElementById('nav');
  const navToggle   = document.getElementById('navToggle');
  const navLinks    = document.getElementById('navLinks');
  const waFloat     = document.getElementById('waFloat');

  /* ---------- Scroll: progresso, nav e wa-float ---------- */
  let ticking = false;
  function onScroll() {
    if (ticking) return;
    ticking = true;
    requestAnimationFrame(() => {
      const y = window.scrollY;
      const max = document.documentElement.scrollHeight - window.innerHeight;
      progressBar.style.width = ((max > 0 ? y / max : 0) * 100) + '%';
      nav.classList.toggle('is-scrolled', y > 40);
      waFloat.classList.toggle('is-visible', y > window.innerHeight * 0.9);
      ticking = false;
    });
  }

  window.addEventListener('scroll', onScroll, { passive: true });
  window.addEventListener('resize', onScroll);
  onScroll();

  /* ---------- Reveal ao rolar ---------- */
  const io = new IntersectionObserver((entries) => {
    for (const e of entries) {
      if (e.isIntersecting) {
        e.target.classList.add('is-visible');
        io.unobserve(e.target);
      }
    }
  }, { threshold: 0.12, rootMargin: '0px 0px -8% 0px' });
  document.querySelectorAll('.reveal').forEach(el => io.observe(el));

  /* ---------- Menu mobile ---------- */
  if (navToggle && navLinks) {
    navToggle.addEventListener('click', () => {
      navLinks.classList.toggle('is-open');
    });

    navLinks.querySelectorAll('a').forEach(a => {
      a.addEventListener('click', () => navLinks.classList.remove('is-open'));
    });
  }
    
 /* ---------- Vitrine de parceiros ---------- */
  const showcaseModal = document.getElementById('showcaseModal');
  const showcaseFrame = document.getElementById('showcaseFrame');
  let showcaseOpener = null;

  function openShowcase() {
    if (!showcaseModal) return;
    showcaseOpener = document.activeElement;
    if (showcaseFrame && showcaseFrame.src !== new URL('vitrine/index.html', location.href).href) {
      showcaseFrame.src = 'vitrine/index.html';
    }
    showcaseModal.hidden = false;
    document.body.classList.add('showcase-open');
    const closeButton = showcaseModal.querySelector('[data-showcase-close]');
    if (closeButton) closeButton.focus();
  }

  function closeShowcase() {
    if (!showcaseModal) return;
    showcaseModal.hidden = true;
    document.body.classList.remove('showcase-open');
    if (showcaseOpener) showcaseOpener.focus();
  }

  document.addEventListener('click', event => {
    if (event.target.closest('[data-showcase-open]')) openShowcase();
    if (event.target.closest('[data-showcase-close]')) closeShowcase();
  });

  window.addEventListener('message', event => {
    if (event.origin !== location.origin) return;
    if (event.data && event.data.type === 'sustainatrip:close-showcase') closeShowcase();
  });

  document.addEventListener('keydown', event => {
    if (event.key === 'Escape' && showcaseModal && !showcaseModal.hidden) closeShowcase();
  });
  /* ---------- Modal Cadastur ---------- */
  document.addEventListener('click', (e) => {
    const opener = e.target.closest('[data-cert-open]');
    if (opener) {
      const modal = document.getElementById(opener.dataset.certOpen);
      if (modal) {
        modal.hidden = false;
        document.body.classList.add('cert-open');
        const closeBtn = modal.querySelector('.cert-modal__close');
        if (closeBtn) closeBtn.focus();
      }
      return;
    }

    const closer = e.target.closest('[data-cert-close]');
    if (closer) {
      const modal = closer.closest('.cert-modal');
      if (modal) {
        modal.hidden = true;
        document.body.classList.remove('cert-open');
      }
    }
  });

  document.addEventListener('keydown', (e) => {
    if (e.key !== 'Escape') return;
    document.querySelectorAll('.cert-modal:not([hidden])').forEach((m) => {
      m.hidden = true;
    });
    document.body.classList.remove('cert-open');
  });
})();