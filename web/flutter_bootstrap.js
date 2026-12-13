{{flutter_js}}
{{flutter_build_config}}

// GitHub Pages cannot send the cross-origin isolation headers, so Skwasm
// runs single-threaded there; the warning about it is expected.
_flutter.loader.load({
  config: { suppressMultithreadingWarning: true },
});
