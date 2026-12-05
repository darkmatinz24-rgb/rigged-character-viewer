# Rigged Character Viewer

A standalone, zero-build Three.js character viewer. It loads the official Three.js `Soldier.glb` sample and exposes its skeletal animation clips in a control panel.

## Live site

After GitHub Pages is enabled with GitHub Actions as the publishing source:

https://darkmatinz24-rgb.github.io/rigged-character-viewer/

## Run locally

Serve this directory with a static HTTP server (ES modules generally should not be opened directly through `file://`):

```bash
python3 -m http.server 8000
```

Open http://localhost:8000/.

## Swap in a custom rigged model

1. Add a `.glb` or `.gltf` model to this repository, or host it at a public HTTPS URL.
2. In `index.html`, replace the URL assigned to `modelUrl` with your model URL.
3. For `.gltf` files with external buffers or textures, keep companion files at the relative paths referenced by the glTF. A self-contained `.glb` is simplest.
4. The model should contain skeletal animation clips. The dropdown is populated from clip names embedded in the asset. Adjust the `preferred` array to change ordering.
5. Ensure the model host permits cross-origin requests (CORS) from the site origin.

## Features

- Three.js 0.160.0 via CDN import map; no bundler or build step.
- GLTFLoader and AnimationMixer with animation crossfades.
- Idle, Walk, Run (when included in the model), plus additional clips.
- OrbitControls for mouse and touch orbit, pinch zoom, and two-finger pan.
- Directional lighting, shadow-receiving ground plane, responsive layout.
- Automatic retry up to three attempts if the sample model fails to load.
