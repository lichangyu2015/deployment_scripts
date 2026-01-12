window.onload = function () {
    setRem();
}
window.onresize = function () {
    setRem();
}

function setRem() {
    var screenWidth = window.innerWidth;
    var danwei = screenWidth / 20;
    var maxWidth = 2000;
    if (screenWidth > maxWidth) {
        danwei = maxWidth / 20;
    }
    var html =document.querySelector("html");
    html.style.fontSize = danwei + "px";
}
