`three.min.js` holds the parts of [three.js](https://threejs.org/) 0.188.0 (MIT licence, see `three.LICENSE`) that `viewer.js` needs. To make it again, in the unpacked npm package `three`:

```bash
cat > entry.js <<'EOF'
export { AmbientLight, Box3, Color, DirectionalLight, Mesh, MeshStandardMaterial, PerspectiveCamera, Scene, Sphere, WebGLRenderer } from 'three';
export { OrbitControls } from 'three/addons/controls/OrbitControls.js';
export { STLLoader } from 'three/addons/loaders/STLLoader.js';
EOF
npx esbuild@0.25.0 entry.js --bundle --format=esm --minify --legal-comments=eof --outfile=three.min.js
```
