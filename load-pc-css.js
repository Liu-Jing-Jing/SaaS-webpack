(function() {
  // Detect if it's a PC client (not mobile/legacy)
  var ua = navigator.userAgent;
  var isMobile = /Mobile|Android|iP(hone|od)|IEMobile|Opera Mini/i.test(ua);
  // Load CSS only on PC clients (not mobile and not legacy)
  if (!isMobile) {
    document.write('<link rel="stylesheet" href="dist/default-theme-2016.css">');
  }
})();
