// The New Year pop-up: plays scene.js once over the whole screen, see-through, then says it is done. The app passes
// window.NOTCH_NEWYEAR = { year, name, notchWidth, notchHeight (points), boomAt (when midnight is, in ms; 0 = play now) }.
(function () {
  var o = window.NOTCH_NEWYEAR || {}, canvas = document.getElementById('scene'), finished = false;
  function done() {
    if (finished) return; finished = true;
    try { window.webkit.messageHandlers.newyearDone.postMessage('done'); } catch (e) { /* Windows closes the window itself */ }
  }
  function plain(ms) {   // no WebGL2: the words, without the show
    var p = document.getElementById('plain'); canvas.style.display = 'none'; p.style.display = 'grid';
    p.textContent = 'Happy New Year ' + (o.year || '') + (o.name ? ', ' + o.name : ''); setTimeout(function () { p.style.display = 'none'; done(); }, ms);
  }
  var w = Math.max(320, innerWidth), h = Math.max(200, innerHeight), px = new Uint8Array(4);
  function build(width) {
    var k = Math.min(window.devicePixelRatio || 1, width / w);
    var c = canvas.cloneNode(false); canvas.replaceWith(c); canvas = c; c.width = Math.round(w * k); c.height = Math.round(h * k);
    return window.NewYearScene && NewYearScene.create(c, { mode: 'overlay', year: o.year, name: o.name, notchWidth: (o.notchWidth || 200) * k, notchHeight: (o.notchHeight || 32) * k });
  }
  /// Draws one of the heaviest frames and waits for it, so a slow graphics chip gets a smaller picture instead of a slow one.
  function cost(s) { s.render(11.0); s.gl.readPixels(0, 0, 1, 1, s.gl.RGBA, s.gl.UNSIGNED_BYTE, px); var t = performance.now(); for (var i = 0; i < 2; i++) { s.render(11.0 + i * 0.1); s.gl.readPixels(0, 0, 1, 1, s.gl.RGBA, s.gl.UNSIGNED_BYTE, px); } return (performance.now() - t) / 2; }

  canvas.style.opacity = 0;
  var scene = build(1920); if (!scene) return plain(5000);
  [1280, 860].forEach(function (width) { if (cost(scene) > 12) { var lose = scene.gl.getExtension('WEBGL_lose_context'); scene = build(width) || scene; if (lose) lose.loseContext(); } });
  canvas.style.opacity = 1;

  if (window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)').matches) {   // one still picture that fades in and out
    scene.render(11.4); setTimeout(function () { canvas.style.opacity = 0; }, 5000); setTimeout(done, 5700); return;
  }
  var start = 0;   // counted from the first frame that is really drawn: a sleeping screen draws none
  (function frame() {
    if (finished) return;
    start = start || performance.now();
    var t = o.boomAt ? scene.boom + (Date.now() - o.boomAt) / 1000 : (performance.now() - start) / 1000;
    if (t >= scene.length) { canvas.style.opacity = 0; return done(); }
    scene.render(Math.max(0, t));
    requestAnimationFrame(frame);
  })();
  canvas.addEventListener('webglcontextlost', done);
})();
