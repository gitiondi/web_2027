window.addEventListener("load", function () {
    // console.log("Hi from discount navbar js");

    var lastPart = window.location.href.split("/").pop();

    const nav = document.querySelector('.discount-navbar')
    fetch('/navbar.html')
        .then(res => res.text())
        .then(data => {

            const parser = new DOMParser();
            const doc = parser.parseFromString(data, 'text/html');

            const navLinks = doc.documentElement.querySelectorAll(".nav-link");

            navLinks.forEach(element => {
                var current = element.getAttribute("href");
                var attrText = element.getAttribute("class");
                if (current == lastPart) {
                    attrText = attrText + " active";
                }
                else {
                    attrText = attrText.replace("active", "");
                }
                element.setAttribute("class", attrText);
            });

            nav.innerHTML = doc.body.innerHTML;
        });
}, false);
