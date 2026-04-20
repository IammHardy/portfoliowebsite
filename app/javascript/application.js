// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
// import "controllers"
import "@fortawesome/fontawesome-free/js/all.js"
import AOS from 'aos';
import 'aos/dist/aos.css';

document.addEventListener("DOMContentLoaded", () => {
  const toggle = document.getElementById("mobile-menu-toggle");
  const menu = document.getElementById("mobile-menu");

  toggle.addEventListener("click", () => {
    menu.classList.toggle("hidden");
    menu.classList.toggle("animate-slide-down");
  });
});


document.addEventListener('turbo:load', () => {
  AOS.init({
    once: true, // animate only once
    duration: 800, // animation duration
  });
});

