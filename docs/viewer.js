// The 3D viewer of the gallery page, and the list of the models that the workflow renders.
const REPOSITORY = 'MerryKombo/3DDesign';
const RAW = `https://raw.githubusercontent.com/${REPOSITORY}/`;
// Filled by .github/workflows/generate-binaries.yml
const RENDERED = 'rendered-models';

const dialog = document.getElementById('viewer');
const stage = dialog.querySelector('.viewer-stage');
const status = dialog.querySelector('.viewer-status');
const wires = dialog.querySelector('.viewer-wires');
const save = dialog.querySelector('.viewer-download');
const encode = path => path.split('/').map(encodeURIComponent).join('/');
const fileUrl = (branch, path) => `${RAW}${branch}/${encode(path)}`;

let scene3d; // made at the first model: three.js is not needed before
let loading; // stops the download when another model is opened or the viewer is closed

let attempts = 0;
async function makeScene() {
    // Browsers remember that a module failed to load: a new try needs a new address
    const three = await import(`./vendor/three.min.js${attempts++ ? `?retry=${attempts}` : ''}`);
    const renderer = new three.WebGLRenderer({ antialias: true });
    renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
    stage.append(renderer.domElement);
    const scene = new three.Scene();
    scene.background = new three.Color('#f1f3f8');
    const camera = new three.PerspectiveCamera(40, 1, 1, 1000);
    camera.up.set(0, 0, 1); // OpenSCAD has Z upwards
    const light = new three.DirectionalLight('#ffffff', 3);
    light.position.set(-1, 1.2, 0.8);
    camera.add(light);
    scene.add(camera, new three.AmbientLight('#ffffff', 0.7));
    const material = new three.MeshStandardMaterial({ color: '#667eea', roughness: 0.65, flatShading: true });
    const controls = new three.OrbitControls(camera, renderer.domElement);
    const draw = () => renderer.render(scene, camera);
    controls.addEventListener('change', draw);
    new ResizeObserver(() => {
        if (!stage.clientWidth || !stage.clientHeight) return;
        renderer.setSize(stage.clientWidth, stage.clientHeight);
        camera.aspect = stage.clientWidth / stage.clientHeight;
        camera.updateProjectionMatrix();
        draw();
    }).observe(stage);

    let mesh;
    const clear = () => {
        if (!mesh) return;
        scene.remove(mesh);
        mesh.geometry.dispose();
        mesh = undefined;
        draw();
    };
    const show = data => {
        clear();
        const geometry = new three.STLLoader().parse(data);
        geometry.center();
        mesh = new three.Mesh(geometry, material);
        scene.add(mesh);
        const size = new three.Box3().setFromObject(mesh);
        const radius = size.getBoundingSphere(new three.Sphere()).radius;
        // On a phone the width decides, not the height
        const halfAngle = Math.atan(Math.tan(camera.fov / 2 * Math.PI / 180) * Math.min(1, camera.aspect));
        const distance = radius / Math.sin(halfAngle) * 1.05;
        camera.near = radius / 100;
        camera.far = distance * 20;
        camera.position.set(-0.45, -0.75, 0.5).setLength(distance);
        camera.updateProjectionMatrix();
        controls.target.set(0, 0, 0);
        controls.update();
        draw();
        return ['x', 'y', 'z'].map(axis => (size.max[axis] - size.min[axis]).toFixed(1));
    };
    return { show, clear, material, draw };
}

async function download(url, signal) {
    const answer = await fetch(url, { signal });
    if (!answer.ok) throw new Error(`GitHub answered ${answer.status}`);
    const chunks = [];
    let bytes = 0;
    for (const reader = answer.body.getReader(); ;) {
        const { done, value } = await reader.read();
        if (done) break;
        chunks.push(value);
        bytes += value.length;
        status.textContent = `Loading… ${(bytes / 1e6).toFixed(1)} MB`;
    }
    return new Blob(chunks, { type: 'application/octet-stream' });
}

async function open(branch, path) {
    loading?.abort();
    const { signal } = loading = new AbortController();
    const url = fileUrl(branch, path);
    dialog.querySelector('.viewer-name').textContent = path.split('/').pop();
    save.hidden = true;
    status.textContent = 'Loading…';
    if (!dialog.open) dialog.showModal();
    history.replaceState(null, '', `#${branch}/${encode(path)}`);
    try {
        scene3d?.then(scene => scene.clear(), () => {});
        const data = await download(url, signal);
        if (signal.aborted) return;
        // The file itself, not its URL: browsers open a text STL from GitHub as code
        URL.revokeObjectURL(save.href);
        save.href = URL.createObjectURL(data);
        save.download = path.split('/').pop();
        save.hidden = false;
        scene3d ??= makeScene().catch(error => {
            scene3d = undefined; // the next model tries again
            throw error;
        });
        const scene = await scene3d;
        const bytes = await data.arrayBuffer();
        if (signal.aborted) return;
        scene.material.wireframe = wires.checked;
        status.textContent = `${scene.show(bytes).join(' × ')} mm`;
    } catch (error) {
        if (signal.aborted) return;
        console.error(error);
        status.textContent = `This model cannot be shown: ${error.message}`;
    }
}

function card({ path, bytes }) {
    const item = document.createElement('div');
    item.className = 'item';
    const picture = document.createElement('img');
    picture.loading = 'lazy';
    picture.alt = path.split('/').pop();
    picture.src = fileUrl(RENDERED, `${path}.png`);
    const name = document.createElement('div');
    name.className = 'item-name';
    name.textContent = path.replace(/^assets\//, '');
    const button = document.createElement('button');
    button.className = 'download-btn';
    button.dataset.branch = RENDERED;
    button.dataset.model = `${path}.stl`;
    button.textContent = `Open in 3D (${(bytes / 1e6).toFixed(1)} MB)`;
    item.append(picture, name, button);
    return item;
}

async function listRendered() {
    const answer = await fetch(fileUrl(RENDERED, 'models.json'));
    if (!answer.ok) return; // nothing published yet: the section stays hidden
    const models = await answer.json();
    const section = document.getElementById('rendered');
    section.querySelector('.badge').textContent = `${models.length} models`;
    section.querySelector('.gallery').append(...models.map(card));
    section.hidden = false;
}

document.addEventListener('click', event => {
    const button = event.target.closest('[data-model]');
    if (button) open(button.dataset.branch, button.dataset.model);
});
dialog.querySelector('.viewer-close').addEventListener('click', () => dialog.close());
wires.addEventListener('change', () => {
    scene3d?.then(scene => {
        scene.material.wireframe = wires.checked;
        scene.draw();
    }, () => {});
});
dialog.addEventListener('close', () => {
    loading?.abort();
    history.replaceState(null, '', location.pathname + location.search);
    scene3d?.then(scene => scene.clear(), () => {});
});

listRendered().catch(console.error);
// A link to one model: #<branch>/<path>. Anybody can write one, so it must stay inside assets/ of this repository
function linkedModel() {
    try {
        const [, branch, path] = /^#(master|rendered-models)\/(.+)$/.exec(location.hash) ?? [];
        const name = decodeURIComponent(path ?? '');
        const inside = new URL(fileUrl(branch, name)).pathname.startsWith(`/${REPOSITORY}/${branch}/assets/`);
        return inside && /\.stl$/i.test(name) ? [branch, name] : null;
    } catch {
        return null; // not a valid address
    }
}
const linked = linkedModel();
if (linked) open(...linked);
