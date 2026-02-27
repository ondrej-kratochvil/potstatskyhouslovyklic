/**
 * Lightbox pro fotogalerii – zobrazení fotky v plném rozlišení po kliknutí
 * Procházení šipkami na klávesnici a ikonami
 */
(function () {
  'use strict';

  const lightbox = document.getElementById('lightbox');
  const lightboxImg = lightbox && lightbox.querySelector('.lightbox-img');
  const lightboxClose = lightbox && lightbox.querySelector('.lightbox-close');
  const lightboxPrev = lightbox && lightbox.querySelector('.lightbox-prev');
  const lightboxNext = lightbox && lightbox.querySelector('.lightbox-next');
  const galleryLinks = document.querySelectorAll('.gallery-link');

  if (!lightbox || !lightboxImg || !galleryLinks.length) return;

  var items = [];
  var currentIndex = 0;

  galleryLinks.forEach(function (link) {
    var img = link.querySelector('img');
    items.push({
      src: link.href,
      alt: link.getAttribute('data-alt') || (img && img.alt) || ''
    });
  });

  function showImage(index) {
    if (index < 0) index = items.length - 1;
    if (index >= items.length) index = 0;
    currentIndex = index;
    lightboxImg.src = items[currentIndex].src;
    lightboxImg.alt = items[currentIndex].alt;
    lightboxPrev.style.visibility = items.length > 1 ? 'visible' : 'hidden';
    lightboxNext.style.visibility = items.length > 1 ? 'visible' : 'hidden';
  }

  function openLightbox(index) {
    showImage(index);
    lightbox.classList.add('is-open');
    lightbox.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
  }

  function closeLightbox() {
    lightbox.classList.remove('is-open');
    lightbox.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }

  function goPrev() {
    showImage(currentIndex - 1);
  }

  function goNext() {
    showImage(currentIndex + 1);
  }

  galleryLinks.forEach(function (link, index) {
    link.addEventListener('click', function (e) {
      e.preventDefault();
      openLightbox(index);
    });
  });

  if (lightboxClose) {
    lightboxClose.addEventListener('click', closeLightbox);
  }

  if (lightboxPrev) {
    lightboxPrev.addEventListener('click', function (e) {
      e.stopPropagation();
      goPrev();
    });
  }

  if (lightboxNext) {
    lightboxNext.addEventListener('click', function (e) {
      e.stopPropagation();
      goNext();
    });
  }

  lightbox.addEventListener('click', function (e) {
    if (e.target === lightbox) closeLightbox();
  });

  document.addEventListener('keydown', function (e) {
    if (!lightbox.classList.contains('is-open')) return;
    if (e.key === 'Escape') closeLightbox();
    if (e.key === 'ArrowLeft') goPrev();
    if (e.key === 'ArrowRight') goNext();
  });
})();
