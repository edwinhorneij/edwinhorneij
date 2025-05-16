const confirmDelete = () => {
    let forms = document.querySelectorAll("form.button_to");
    for (let form of forms) {
        if (form.dataset.hasOwnProperty("confirm")) {
            console.log(form);
            console.log(form.dataset.confirm);
            form.addEventListener("submit", (event) => {
                let response = confirm(form.dataset.confirm);
                if (!response) {
                    event.preventDefault();
                }
            });
        }
    }
}
export { confirmDelete };
