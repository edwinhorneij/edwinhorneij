import feather from "feather-icons";
import { fadeAndRemoveElement } from "../shared/fade_and_remove_element";
import { confirmDelete } from "./confirm_delete";

window.addEventListener("turbo:load", (event) => {
    let elements = document.querySelectorAll(".fade");
    elements.forEach(el => setTimeout(fadeAndRemoveElement, 3000, el));

    feather.replace({"width": 18, height: 18});
    confirmDelete();
});
