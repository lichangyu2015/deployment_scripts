var documentElement = document.documentElement;
console.log(documentElement)
function callback(){
    var clientWidth = documentElement.clientWidth;
    // clientWidth = clientWidth < 800 ? clientWidth:800;
    documentElement.style.fontSize = clientWidth / 10 + 'px';
}
document.addEventListener('DOMContentLoaded',callback);
window.onresize = callback;
// window.addEventListener('orientationchange' in window ? 'orientationchange' : 'resize')