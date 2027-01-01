# The New Year animation

One WebGL2 scene, `NotchWindows/src/js/newyear/scene.js`, with no libraries, images or network. Every frame depends only on the time passed to `render(t)`, so it can play live or be rendered frame by frame.

- 0 to 2.2 s: liquid gold drips out of the notch. 2.4 to 5.4 s: 3, 2, 1. 5.4 s: midnight. 7 to 13 s: the year, fireworks, and "Happy New Year" written by a sparkler, with the name from Settings. 13 to 15 s: back into the notch.
- `mode: 'overlay'` is see-through, for the apps. `mode: 'clip'` has its own night sky, skyline and water, for a video.
- The year is a parameter, so nothing needs changing next January.
- `play.js` times one heavy frame first and uses a smaller picture on a slow graphics chip. With Reduce Motion it shows one still picture. Without WebGL2 it shows the words.
- When it plays: `NewYearLogic.swift` and `services/newyear.js`, which must stay the same (`tests/newyear.test.mjs` checks the timings).
- It is silent in the apps.
