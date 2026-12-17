# Episode 04 · Diffusers.js Offline Browser AI Studio (WebGPU)

Run state-of-the-art **Image, Video, 4× Upscaling, and Music** diffusion models **100% locally inside Chrome/Edge via WebGPU** — zero backend servers, zero Python setup, zero API keys, and zero cloud uploads.

> Released by Hugging Face on **December 15, 2026** (`Diffusers.js` + `@huggingface/kernels`).

---

## 1. Supported Model Families & Hardware Sizing

| Category | Models Built-In | Recommended Memory | Best Use Case |
| :--- | :--- | :--- | :--- |
| **Flagship Images** | `FLUX.3 Klein`, `Qwen-Image 2.1`, `Ideogram 4.6` | 16 GB+ Unified / VRAM | Studio image gen, crisp poster typography, unlimited local drafts |
| **Lightweight Images** | `DreamLite`, `Bonsai Image` | 8 GB+ | Thin laptops & integrated GPUs |
| **Upscaling** | `Kandinsky ImageSR 2.0` | 8–16 GB | 2× / 4× local crisp detail restoration |
| **Video (T2V)** | `Wan 2.1` | 24 GB+ (Apple M Pro/Max or RTX) | Private local short-clip video rendering |
| **Music (T2M)** | `ACE-Step 1.5 XL Turbo` | 8 GB+ | Full songs with vocals & instruments locally |

*Initial model downloads range from **~3.6 GB to 13 GB** directly from Hugging Face Hub in native `safetensors`, `GGUF`, `MLX`, or `bitsandbytes NF4` weights (zero conversion step). Once cached in browser storage, runs 100% offline.*

---

## 2. 30-Second Chrome / Edge WebGPU Pre-Flight Check

1. Update **Google Chrome** or **Microsoft Edge** to the latest stable version.
2. Open `chrome://gpu` in your address bar and search `WebGPU`.
3. Confirm it reads **`Hardware accelerated`**.
4. Keep at least **20 GB** of free disk space for browser model caching.
5. Try the minimal local starter page in [`index.html`](./index.html) (serve via `npx serve .` or `python3 -m http.server 8080`).

---

## 3. Minimal Python-Like Diffusers.js Snippet

```javascript
import { DiffusionPipeline } from "@huggingface/diffusers";

const pipe = await DiffusionPipeline.from_pretrained(
  "black-forest-labs/FLUX.3-Klein",
  { device: "webgpu", dtype: "fp16" }
);

const result = await pipe.generate({
  prompt: "Prestige champagne-gold futuristic studio, volumetric lighting, 4k",
  steps: 8,
  seed: 20261217,
});

// Always dispose before swapping large models in the same tab
await pipe.dispose();
```

---

## 4. Troubleshooting Cheat Sheet

- **Out of Memory (OOM) in browser tab**: Switch to `Bonsai Image` / `DreamLite` or `NF4` quantized weights, enable CPU offloading, and call `await pipe.dispose()` between models.
- **Verify true offline mode**: After the first weight download finishes, open Chrome DevTools → Network → check **Offline** and re-run generation.
