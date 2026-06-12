// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
document.addEventListener("turbo:load", () => {
  document.querySelectorAll(".mySwiper").forEach((el) => {
    new Swiper(el, {
      loop: true,
      pagination: {
        el: el.querySelector(".swiper-pagination"),
      },
      navigation: {
        nextEl: el.querySelector(".swiper-button-next"),
        prevEl: el.querySelector(".swiper-button-prev"),
      },
    });
  });
});