/**
 * Hamburger menu pro mobilní zobrazení
 */
(function () {
  'use strict';

  const hamburger = document.querySelector('.hamburger');
  const nav = document.querySelector('.nav-main');

  if (!hamburger || !nav) return;

  hamburger.addEventListener('click', function () {
    hamburger.classList.toggle('is-open');
    nav.classList.toggle('is-open');
    document.body.style.overflow = nav.classList.contains('is-open') ? 'hidden' : '';
  });

  // Zavřít menu při kliknutí na odkaz (mobil)
  nav.querySelectorAll('a').forEach(function (link) {
    link.addEventListener('click', function () {
      hamburger.classList.remove('is-open');
      nav.classList.remove('is-open');
      document.body.style.overflow = '';
    });
  });
})();
