# 3D CAD Viewer (V1.8)

Web-based 3D CAD & model viewer yang berjalan langsung di browser tanpa instalasi software tambahan dan tanpa upload file ke server (100% client-side).

**Author:** Rieno Anggarashya Prasetyo  
**Live Demo:** [https://nicholaslawliett-del.github.io/3d-viewer-v1.8/](https://nicholaslawliett-del.github.io/3d-viewer-v1.8/)

---

## Fitur Utama

- **Multi-Format Support:** Mendukung file `STP` / `STEP`, `STL`, `OBJ` (+ `MTL`), `3MF`, dan `SKP`.
- **Client-Side Processing:** Parsing CAD menggunakan WebAssembly (`occt-import-js`) sehingga file tetap aman di perangkat pengguna.
- **Interactive Controls:** Orbit, pan, zoom, section/clipping plane, serta estimasi dimensi dan berat material.
- **Lightweight:** Dibangun dengan HTML5, JavaScript, dan Three.js tanpa framework berat.

## Teknologi yang Digunakan

- **Three.js** — Rendering 3D WebGL
- **occt-import-js (WebAssembly)** — Parsing file CAD (`STEP` / `STP` / `IGES`)
- **HTML5 / CSS3 / Vanilla JS** — Antarmuka pengguna

## Cara Menjalankan Secara Lokal

1. Clone repository ini:
   ```bash
   git clone https://github.com/nicholaslawliett-del/3d-viewer-v1.8.git
   cd 3d-viewer-v1.8
   ```
2. Jalankan local server (karena browser memblokir WebAssembly pada `file://`):
   - Menggunakan Node.js:
     ```bash
     node server.js
     ```
   - Atau jalankan `run_viewer.bat` di Windows.
3. Buka browser dan akses alamat lokal yang ditampilkan.

---

*Catatan: Repository ini dipublikasikan sebagai portofolio pribadi.*
