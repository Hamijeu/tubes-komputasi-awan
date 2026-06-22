const navToggle = document.querySelector('.nav-toggle');
const navMenu = document.querySelector('.nav-menu');
const lightbox = document.querySelector('.lightbox');
const lightboxImage = lightbox.querySelector('img');
const closeButton = document.querySelector('.lightbox-close');

navToggle.addEventListener('click', () => {
  const isOpen = navMenu.classList.toggle('open');
  navToggle.setAttribute('aria-expanded', String(isOpen));
});

navMenu.querySelectorAll('a').forEach((link) => {
  link.addEventListener('click', () => {
    navMenu.classList.remove('open');
    navToggle.setAttribute('aria-expanded', 'false');
  });
});

document.querySelectorAll('.gallery-button').forEach((button) => {
  button.addEventListener('click', () => {
    const thumbnail = button.querySelector('img');
    lightboxImage.src = button.dataset.full;
    lightboxImage.alt = thumbnail.alt;
    lightbox.showModal();
  });
});

const closeLightbox = () => {
  lightbox.close();
  lightboxImage.src = '';
};

closeButton.addEventListener('click', closeLightbox);
lightbox.addEventListener('click', (event) => {
  if (event.target === lightbox) closeLightbox();
});

document.addEventListener('keydown', (event) => {
  if (event.key === 'Escape' && lightbox.open) closeLightbox();
});

document.querySelector('#year').textContent = new Date().getFullYear();
