import "@hotwired/turbo-rails"
import "@fortawesome/fontawesome-free/js/all.js"

function initialiseNavigation() {
  const toggle = document.getElementById("mobile-menu-toggle")
  const menu = document.getElementById("mobile-menu")
  if (!toggle || !menu || toggle.dataset.bound === "true") return

  toggle.dataset.bound = "true"
  toggle.addEventListener("click", () => {
    const isExpanded = toggle.getAttribute("aria-expanded") === "true"
    toggle.setAttribute("aria-expanded", String(!isExpanded))
    menu.classList.toggle("hidden", isExpanded)
  })

  menu.querySelectorAll("a").forEach((link) => {
    link.addEventListener("click", () => {
      menu.classList.add("hidden")
      toggle.setAttribute("aria-expanded", "false")
    })
  })
}

document.addEventListener("turbo:load", initialiseNavigation)
document.addEventListener("DOMContentLoaded", initialiseNavigation)
