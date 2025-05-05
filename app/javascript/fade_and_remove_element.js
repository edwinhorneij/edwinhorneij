const fadeAndRemoveElement = function(element) {
    element.addEventListener("transitionend", () => {
        element.innerHTML = "";
        element.remove();
    });
    element.classList.add("invisible");
};
export { fadeAndRemoveElement };
