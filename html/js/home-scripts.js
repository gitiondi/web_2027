window.addEventListener("load", function () {

    var pageContent = document.getElementById("page-content");
    setTimeout(function () {
        pageContent.removeAttribute("style");
    }, 100);

    const showpage = document.querySelector("#show-page");   
    const mainContent = document.querySelector("#main-content");
    const imageDiv = mainContent.querySelector("#image-div");
    const textDiv1 = mainContent.querySelector("#text-div-1");
    const textDiv2 = mainContent.querySelector("#text-div-2");
    const textDiv3 = mainContent.querySelector("#text-div-3");
    const textDiv4 = mainContent.querySelector("#text-div-4");

    const display = "display";
    const block = "block";
    const none = "none";

    mainContent.addEventListener("click", function () {

        var dataPage = showpage.dataset.page;

        switch (dataPage) {
            case "0":
                showpage.dataset.page = "1";
                imageDiv.style.setProperty(display, none);
                textDiv1.style.setProperty(display, block);
                textDiv2.style.setProperty(display, none);
                textDiv3.style.setProperty(display, none);
                textDiv4.style.setProperty(display, none);
                break;
            case "1":
                showpage.dataset.page = "2";
                imageDiv.style.setProperty(display, none);
                textDiv1.style.setProperty(display, none);
                textDiv2.style.setProperty(display, block);
                textDiv3.style.setProperty(display, none);
                textDiv4.style.setProperty(display, none);
                break;
            case "2":
                showpage.dataset.page = "3";
                imageDiv.style.setProperty(display, none);
                textDiv1.style.setProperty(display, none);
                textDiv2.style.setProperty(display, none);
                textDiv3.style.setProperty(display, block);
                textDiv4.style.setProperty(display, none);
                break;
            case "3":
                showpage.dataset.page = "4";
                imageDiv.style.setProperty(display, none);
                textDiv1.style.setProperty(display, none);
                textDiv2.style.setProperty(display, none);
                textDiv3.style.setProperty(display, none);
                textDiv4.style.setProperty(display, block);
                break;
            case "4":
                showpage.dataset.page = "0";
                imageDiv.style.setProperty(display, block);
                textDiv1.style.setProperty(display, none);
                textDiv2.style.setProperty(display, none);
                textDiv3.style.setProperty(display, none);
                textDiv4.style.setProperty(display, none);
                break;
                default:
                showpage.dataset.page = "0";
                imageDiv.style.setProperty(display, block);
                textDiv1.style.setProperty(display, none);
                textDiv2.style.setProperty(display, none);
                textDiv3.style.setProperty(display, none);
                break;
        }
    });

}, false);

// todo debug 08.07.2023

// var mainText;
// var positionSource;

// window.onload = function () {

//     mainText = document.getElementById('main-text');
//     positionSource = {top: 70};

//     setValue();
//     var gui = new dat.GUI();
//     gui.add(positionSource, 'top', 0, 70).onChange(setValue);
// };

// function setValue() {
//     mainText.style.top = positionSource.top + "%";
// }
