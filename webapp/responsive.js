/*
 * Vokatra.mg — adaptation desktop / tablette.
 * La maquette est prévue pour 1366 px de large. Pour les largeurs comprises
 * entre 768 et 1365 px, on met à l'échelle la page proportionnellement afin de
 * respecter le design sans le déformer. En dessous de 768 px (téléphone), la
 * version mobile n'est pas encore prise en charge : le site reste lisible avec
 * un défilement horizontal.
 */
(function () {
    var DESIGN_WIDTH = 1366;
    var MIN_SUPPORTED_WIDTH = 768;

    function fitToScreen() {
        var width = document.documentElement.clientWidth || window.innerWidth || DESIGN_WIDTH;
        var scale = Math.min(1, Math.max(MIN_SUPPORTED_WIDTH / DESIGN_WIDTH, width / DESIGN_WIDTH));
        document.documentElement.style.zoom = String(scale);
        document.documentElement.setAttribute('data-vokatra-scale', scale.toFixed(3));
    }

    fitToScreen();
    window.addEventListener('resize', fitToScreen);
})();
