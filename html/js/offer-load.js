window.addEventListener("load", function () {

    const placeholderIntro = document.querySelector("#placeholder-intro");
    const placeholderEntry = document.querySelector("#placeholder-entry");
    const placeholderPython1 = document.querySelector("#placeholder-python1");
    const placeholderJs = document.querySelector("#placeholder-js");
    const placeholderSharp1 = document.querySelector("#placeholder-sharp1");
    const placeholderSharp2 = document.querySelector("#placeholder-sharp2");
    

    fetch('/html-snippets/offer-intro.html')
        .then(res => res.text())
        .then(data => {
            placeholderIntro.innerHTML = data;
        });

    fetch('/html-snippets/offer-entry.html')
        .then(res => res.text())
        .then(data => {
            placeholderEntry.innerHTML = data;
        });

    fetch('/html-snippets/offer-python1.html')
        .then(res => res.text())
        .then(data => {
            placeholderPython1.innerHTML = data;
        });

        fetch('/html-snippets/offer-js.html')
        .then(res => res.text())
        .then(data => {
            placeholderJs.innerHTML = data;
        });

        fetch('/html-snippets/offer-sharp1.html')
        .then(res => res.text())
        .then(data => {
            placeholderSharp1.innerHTML = data;
        });

        fetch('/html-snippets/offer-sharp2.html')
        .then(res => res.text())
        .then(data => {
            placeholderSharp2.innerHTML = data;
        });

}, false);
