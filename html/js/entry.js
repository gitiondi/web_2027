window.addEventListener("load", function () {
    var pageContent = document.getElementById("page-content");
    setTimeout(function () {
        pageContent.removeAttribute("style");
    }, 100);
}, false);
