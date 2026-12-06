# Film Pipeline — Phase 1

The renderer is isolated under /film; the existing root character viewer is preserved.

Preview: https://darkmatinz24-rgb.github.io/rigged-character-viewer/film/

Phase 1 is 480 frames at 24 fps (20 seconds), 1920×1080, two cloned actors, Idle/Run/Attack timeline entries, four hard-cut shots, interpolated camera moves, lightFlash/titleCard events, and deterministic frame rendering through window.renderFrame(frame). Preview controls include play/pause, loop, shot markers and a touch-friendly scrubber.

Model caveat: Three.js Soldier.glb supplies Idle and Run but no genuine Attack take. Attack is currently a slower Run-derived placeholder. Replace the model URL and Attack.source with a rigged GLB containing an attack animation. SkeletonUtils.clone isolates actor skeletons. No soundtrack or SFX are bundled; optional music muxing is available in render/encode.sh.