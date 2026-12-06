<img src="assets/icon.svg" width="64" height="64" alt="">

# Template LaTeX Laporan Individu Kegiatan Magang (SSMI IPB)

Templat LaTeX tidak resmi (*unofficial*) untuk **Laporan Individu Kegiatan Magang** Sekolah Sains Data, Matematika, dan Informatika (SSMI), Institut Pertanian Bogor. Templat ini diadaptasi dari templat Word `Template Laporan Magang SSMI 2026` serta **Pedoman Penyajian Tugas Akhir (PPTA) IPB Edisi ke-5 (2025/2026)**.

## Struktur Berkas

```text
.
├── main.tex                          # Berkas utama (entry point)
├── config/
│   ├── ipb-magang.sty                # Style utama (margin, font, bab, sitasi CSE-9)
│   ├── information.tex               # Identitas mahasiswa, mitra, pembimbing, saklar panduan
│   └── hyphenation-id.tex            # Daftar pemenggalan kata bahasa Indonesia
├── preliminaries/
│   ├── cover.tex                     # Halaman judul / sampul (margin 3-3-3-3 cm)
│   ├── lembar-pengesahan.tex         # Lembar pengesahan (halaman i)
│   ├── prakata.tex                   # Prakata
│   └── daftar-isi.tex                # Daftar Isi, Tabel, Gambar, dan Lampiran otomatis
├── chapters/
│   ├── bab-1.tex                     # I. GAMBARAN UMUM MITRA MAGANG
│   ├── bab-2.tex                     # II. PELAKSANAAN KEGIATAN MAGANG
│   ├── bab-3.tex                     # III. [JUDUL STUDI KASUS]
│   └── bab-4.tex                     # IV. PENUTUP
├── backmatter/
│   ├── daftar-pustaka.tex            # Daftar Pustaka (Harvard nama-tahun, CSE edisi ke-9)
│   └── lampiran.tex                  # Lampiran 1 s.d. Lampiran 4
├── refs/
│   └── daftar-pustaka.bib            # Basis data referensi BibTeX
├── resources/
│   └── ipb-logo.png                  # Logo IPB University untuk sampul
├── .latexmkrc                       # Konfigurasi LuaLaTeX + Biber
├── .chktexrc                         # Konfigurasi linter ChkTeX
├── make.bat                          # Skrip build Windows
└── Makefile                          # Skrip build Linux/macOS/Windows
```

## Cara Penggunaan

1. Isi seluruh identitas laporan, mitra magang, dosen pembimbing, mentor, dan periode magang di `config/information.tex`.
2. Tulis isi laporan pada berkas di `preliminaries/`, `chapters/`, dan `backmatter/`.
3. Tambahkan referensi ke `refs/daftar-pustaka.bib` dan sitasi dengan `\citep{kunci}` atau `\citet{kunci}`.
4. Sebelum mengumpulkan laporan final, ubah `\newcommand{\TampilkanPanduan}{true}` di `config/information.tex` menjadi `false` agar seluruh teks panduan abu-abu dan contoh daftar pustaka yang tidak disitasi otomatis hilang.

## Kompilasi

Disarankan menggunakan **LuaLaTeX + Biber** agar font sistem **Times New Roman** dipakai sesuai pedoman IPB.

- **Windows (`cmd` / PowerShell):**
  ```powershell
  .\make.bat build
  .\make.bat validate
  .\make.bat clean
  ```
- **Linux / macOS (`make`):**
  ```bash
  make build
  make validate
  make clean
  ```
- **Langsung dengan `latexmk`:**
  ```bash
  latexmk -lualatex -output-directory=build -jobname=tmp main.tex
  ```
- **Overleaf:** unggah seluruh direktori proyek ke Overleaf, lalu pilih compiler **LuaLaTeX** pada menu *Settings*.

Hasil kompilasi tersimpan sebagai `main.pdf` dan `dist/Laporan_Magang_<Prodi>_<Nama>_<Tahun>.pdf`.

## Ringkasan Ketentuan Teknis (SSMI 2026 & PPTA IPB)

| Unsur | Ketentuan |
| --- | --- |
| Ukuran kertas | A4 (21 x 29,7 cm), potret (gunakan `\begin{landscape}...\end{landscape}` bila perlu lanskap) |
| Margin | Sampul: 3 cm keempat sisi; Halaman isi: kiri 4 cm, atas/kanan/bawah 3 cm |
| Huruf | Teks utama Times New Roman 12 pt; Judul bab 14 pt tebal; Subbab 12 pt tebal; Sub-subbab 12 pt biasa; Catatan kaki tabel/gambar 10 pt |
| Spasi & paragraf | Spasi tunggal (1,0), rata kiri-kanan, inden baris pertama 1 cm |
| Penomoran bab | Bab Romawi tanpa titik (`I`, `II`, `III`, `IV`); Subbab Arab (`1.1`, `2.1`); Sub-subbab tiga tingkat (`3.5.1`) dengan isi menjorok 0,5 cm |
| Nomor halaman | Sampul tanpa nomor; Bagian awal Romawi kecil (`i, ii, iii, ...`) tengah bawah; Bagian utama dan akhir Arab (`1, 2, 3, ...`) tengah bawah |
| Tabel & Gambar | Penomoran Arab berurutan seluruh laporan; judul tabel di atas rata kiri tanpa titik akhir; judul gambar di bawah rata tengah; tabel hanya memakai garis mendatar (`booktabs`) |
| Kepustakaan | Harvard (nama-tahun) gaya CSE edisi ke-9 (2024), urut abjad, `dan` untuk 2 penulis, *et al.* untuk >2 penulis di teks dan >5 penulis di daftar pustaka |

## Kredit dan Atribusi

- Struktur proyek, konfigurasi style, aturan pemenggalan bahasa Indonesia, dan skrip build pada templat ini diadaptasi dari [raihanpka/ipb-thesis-latex](https://github.com/raihanpka/ipb-thesis-latex) karya **Raihan Putra Kirana** ([@raihanpka](https://github.com/raihanpka)) beserta para kontributornya (berlisensi MIT).
- Templat Word acuan (`Template Laporan Magang SSMI 2026`) dan **Pedoman Penyajian Tugas Akhir (PPTA) IPB** merupakan milik **IPB University**. Templat LaTeX ini dibuat secara mandiri, tidak resmi (*unofficial*), dan tidak terafiliasi dengan IPB University.

## Lisensi

Kode sumber dan skrip build templat ini dilisensikan di bawah [Lisensi MIT](LICENSE). Logo IPB (`resources/ipb-logo.png`), templat Word acuan, dan pedoman PPTA tetap menjadi milik **IPB University**.
