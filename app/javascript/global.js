import { fadeAndRemoveElement } from "./fade_and_remove_element";

window.addEventListener("turbo:load", (event) => {
    let elements = document.querySelectorAll(".fade");
    elements.forEach(el => setTimeout(fadeAndRemoveElement, 3000, el));

    console.log("turbo:load");
});
