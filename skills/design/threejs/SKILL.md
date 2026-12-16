---
name: threejs
description: Build and debug interactive 3D WebGL scenes with Three.js (scene, camera, renderer, lights, materials, GLTF loading, controls, and GPU disposal). Use when the user asks for Three.js, WebGL 3D scenes, GLTF models, or 3D canvas debugging.
---

# Three.js, WebGL 3D Scenes Skill

## When to use

- Real 3D: product spins, interactive hero scenes, shaders/material effects, 3D data viz
- You need full control beyond “background effects”
- You can budget time for asset pipeline + performance tuning

## Core mental model

- Create:
  - `Scene` (root graph)
  - `Camera` (Perspective/Orthographic)
  - `Renderer` (`WebGLRenderer`)
  - `Mesh` = `Geometry` + `Material`
  - Lights (if using non-unlit materials)
- Render loop:
  - `requestAnimationFrame(animate)`
  - Update time-based animations, controls, mixers, then `renderer.render(scene, camera)`

## Key APIs/patterns

- Setup:
  - `const renderer = new THREE.WebGLRenderer({ canvas, antialias, alpha })`
  - `renderer.setSize(width, height, false)`
  - `renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2))`
- Camera:
  - `camera.aspect = width / height; camera.updateProjectionMatrix()`
- Scene graph:
  - `scene.add(object)` / `object.position/rotation/scale`
- Loading assets:
  - `GLTFLoader` (models), `TextureLoader` (images), `DRACOLoader` (compressed glTF)
- Controls (common):
  - `OrbitControls` (debug/product), `PointerLockControls` (FPS), custom pointer handlers
- Cleanup (important in SPAs):
  - `geometry.dispose()`, `material.dispose()`, `texture.dispose()`, `renderer.dispose()`
  - Remove event listeners; cancel RAF.

## Common pitfalls

- Not handling resize → stretched/cropped rendering
- Too high devicePixelRatio → mobile GPU meltdown
- Leaking WebGL resources (not disposing) → crashes after route changes
- Loading huge textures/models → slow start; use compressed textures, Draco/KTX2, smaller maps
- Using too many lights/shadows → expensive; fake lighting with baked textures when possible

## Quick recipes

### 1) Scene recipe with resize guard, visibility pause, reduced motion, and disposal

```js
import * as THREE from "three";

const canvas = document.querySelector("#c");
const renderer = new THREE.WebGLRenderer({
  canvas,
  antialias: true,
  alpha: true,
});

const scene = new THREE.Scene();
const camera = new THREE.PerspectiveCamera(45, 1, 0.1, 100);
camera.position.set(0, 0, 4);

const geometry = new THREE.BoxGeometry(1, 1, 1);
const material = new THREE.MeshStandardMaterial({ color: 0x7c3aed });
const mesh = new THREE.Mesh(geometry, material);
scene.add(mesh);

scene.add(new THREE.AmbientLight(0xffffff, 0.8));
const dir = new THREE.DirectionalLight(0xffffff, 0.8);
dir.position.set(2, 2, 2);
scene.add(dir);

const reducedMotionQuery = window.matchMedia(
  "(prefers-reduced-motion: reduce)"
);
let rafId = 0;

function renderFrame() {
  renderer.render(scene, camera);
}

function resize() {
  const w = canvas.clientWidth;
  const h = canvas.clientHeight;
  if (w === 0 || h === 0) return;
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
  renderer.setSize(w, h, false);
  camera.aspect = w / h;
  camera.updateProjectionMatrix();
  if (reducedMotionQuery.matches) renderFrame();
}

function animate(t) {
  if (document.hidden || reducedMotionQuery.matches) {
    rafId = 0;
    return;
  }
  mesh.rotation.y = t * 0.0006;
  renderFrame();
  rafId = requestAnimationFrame(animate);
}

function syncLoop() {
  if (document.hidden || reducedMotionQuery.matches) {
    cancelAnimationFrame(rafId);
    rafId = 0;
    if (reducedMotionQuery.matches) renderFrame();
  } else if (!rafId) {
    rafId = requestAnimationFrame(animate);
  }
}

window.addEventListener("resize", resize);
document.addEventListener("visibilitychange", syncLoop);
reducedMotionQuery.addEventListener("change", syncLoop);

resize();
renderFrame();
syncLoop();

// Call on unmount / route change to release WebGL and GPU resources:
export function dispose() {
  cancelAnimationFrame(rafId);
  window.removeEventListener("resize", resize);
  document.removeEventListener("visibilitychange", syncLoop);
  reducedMotionQuery.removeEventListener("change", syncLoop);
  geometry.dispose();
  material.dispose();
  renderer.dispose();
}
```

### 2) Respect reduced motion and hidden tabs

- Under `prefers-reduced-motion: reduce`, render a composed still frame once (and on resize) with no continuous `requestAnimationFrame` loop.
- Pause animation when `document.hidden` is true so offscreen tabs do not burn GPU cycles.
- Dispose every created `geometry`, `material`, `texture`, and the `renderer` when unmounting to avoid WebGL context leaks.

## What to ask the user

- Is this decorative (hero) or functional 3D (product viewer)?
- Target devices: mobile? older iPhones?
- Asset format availability (glTF, HDRI, textures) and file size constraints
- Accessibility/reduced motion requirements

## References

- Official Three.js documentation index in [`REFERENCES.md`](REFERENCES.md).
