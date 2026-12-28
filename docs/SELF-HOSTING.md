# Menjalankan runtime Lunarpride secara pribadi

GitHub Pages milik proyek hanya meng-host halaman menu dan pemeriksaan browser. Folder hasil build `site/` berisi engine dan resource yang dibangun dari instalasi Minecraft 26.3. Jangan commit atau unggah folder itu ke repo publik kecuali kamu memiliki hak distribusi yang sesuai.

## Jalankan dari Codespaces

Pastikan build pribadi sudah tersedia di folder `site/` pada Codespace kamu. Dari terminal di root repo, jalankan:

```bash
python3 scripts/serve_minecraft_web.py --port 8262
```

Buka tab **Ports** di Codespaces dan buka port **8262**. Pertahankan visibilitas port **Private**. Salin alamat HTTPS yang diberikan Codespaces.

Buka [Lunarpride Client](https://adihoreg.github.io/lunarpride-client/), pilih **Connect your runtime**, tempel alamat Codespaces tadi, lalu buka runtime. URL runtime disimpan di browser perangkat itu saja.

## Catatan

- Server harus menyajikan isi folder `site/` yang sudah berhasil di-stage, bukan folder repo `public/`.
- Jangan memasukkan file `.jar`, aset Minecraft, WASM hasil build, token, atau kredensial ke repo publik.
- Gunakan instalasi Minecraft yang kamu miliki dan patuhi ketentuan distribusi Minecraft serta lisensi komponen proyek.
- Port Private hanya bisa dibuka oleh akun yang punya akses ke Codespace; ini bukan hosting publik untuk teman.
- GitHub Pages tidak akan otomatis menjalankan server Codespaces atau membuat runtime tetap online. Codespace harus berjalan saat dipakai.
- Jika runtime belum dibangun, perintah server tidak akan membuat build tersebut secara otomatis. Ikuti langkah build pada `build.py` dan `scripts/stage_site.py` terlebih dahulu.
