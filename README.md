# CV — Abdan Zam Zam Ramadhan

Repository untuk mengelola dan men-generate CV **Abdan Zam Zam Ramadhan** (*Senior Software Engineer*) dari template HTML/CSS ke format PDF (A4, 2 halaman).

## 📄 Download PDF

- Versi terbaru (root): [`CV_Abdan_Zam_Zam_Ramadhan.pdf`](./CV_Abdan_Zam_Zam_Ramadhan.pdf)
- Output generator: [`output/CV_Abdan_Zam_Zam_Ramadhan.pdf`](./output/CV_Abdan_Zam_Zam_Ramadhan.pdf)

## 📁 Struktur Repository

```text
.
├── CV_Abdan_Zam_Zam_Ramadhan.pdf          # Salinan PDF terbaru di root repo
├── README.md                              # Dokumentasi repository
├── data/
│   └── cv.yaml                            # Data terstruktur CV dalam format YAML
├── output/
│   └── CV_Abdan_Zam_Zam_Ramadhan.pdf      # Hasil PDF yang di-generate oleh script
├── scripts/
│   └── generate.sh                        # Script generator PDF (Chrome headless / Puppeteer)
└── template/
    └── cv.html                            # Template HTML/CSS + data & renderer DOM
```

## 🛠️ Prasyarat

Pilih salah satu runtime berikut untuk men-generate PDF:

- **Google Chrome / Chromium** (`google-chrome`, `chromium`, atau `chromium-browser`), atau
- **Node.js + Puppeteer** (jika Chrome tidak ditemukan, `scripts/generate.sh` akan mencoba fallback instalasi `puppeteer` via `npm`).

## 🚀 Cara Menggunakan

### 1. Preview di Browser

Buka langsung [`template/cv.html`](./template/cv.html) di browser untuk melihat tampilan CV secara interaktif.

### 2. Edit Konten CV

1. Perbarui data pada objek `cvData` (serta bagian kontak di `<div class="header">`) di [`template/cv.html`](./template/cv.html).
2. Sinkronkan perubahan yang sama ke [`data/cv.yaml`](./data/cv.yaml) sebagai dokumentasi data terstruktur.

> **Catatan:** Saat ini [`template/cv.html`](./template/cv.html) merender konten langsung dari objek `cvData` di dalam `<script>` agar file HTML bisa dibuka langsung di browser tanpa server lokal.

### 3. Generate Ulang PDF

Jalankan perintah berikut dari root repository:

```bash
bash scripts/generate.sh
```

Script akan:
1. Merender [`template/cv.html`](./template/cv.html) ke ukuran kertas **A4** dengan background cetak aktif dan tanpa header/footer browser.
2. Menyimpan hasil PDF ke [`output/CV_Abdan_Zam_Zam_Ramadhan.pdf`](./output/CV_Abdan_Zam_Zam_Ramadhan.pdf).
3. Menyalin PDF yang sama ke [`CV_Abdan_Zam_Zam_Ramadhan.pdf`](./CV_Abdan_Zam_Zam_Ramadhan.pdf) di root repository agar kedua lokasi tetap sinkron.
