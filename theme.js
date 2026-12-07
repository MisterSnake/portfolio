// Theme toggle shared by /en/ and /es/. Labels come from data attributes so each page stays in its language.
(function () {
  var root = document.documentElement;
  var btn = document.getElementById('theme-toggle');
  function sync() {
    var light = root.getAttribute('data-theme') === 'light';
    btn.setAttribute('aria-pressed', String(light));
    btn.setAttribute('aria-label', light ? btn.dataset.labelDark : btn.dataset.labelLight);
  }
  btn.addEventListener('click', function () {
    var next = root.getAttribute('data-theme') === 'light' ? 'dark' : 'light';
    root.setAttribute('data-theme', next);
    localStorage.setItem('theme', next);
    sync();
  });
  sync();
  var year = document.getElementById('year');
  if (year) year.textContent = new Date().getFullYear();
})();
