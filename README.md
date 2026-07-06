# PdaNet+ WiFi Direct untuk Linux Mint

Proyek ini menyediakan tool antarmuka grafis (GUI) yang sangat sederhana untuk menghubungkan Linux Mint dengan internet dari smartphone via aplikasi PdaNet+ (menggunakan fitur *WiFi Direct Hotspot*).

Karena aplikasi desktop PdaNet+ tidak memiliki klien resmi untuk Linux, skrip ini mempermudah Anda melakukan pengaturan **Proxy** secara otomatis baik untuk sistem Desktop (Browser dll), Command Line (Terminal), dan sistem instalasi paket (APT).

## Cara Penggunaan

1. **Persiapan di HP (Android):**
   - Buka aplikasi **PdaNet+**.
   - Centang opsi **"WiFi Direct Hotspot"**.
   - Perhatikan informasi yang muncul di layar HP (Nama WiFi/SSID, Password, Proxy IP, dan Port). Biasanya IP-nya adalah `192.168.49.1` dan Port `8000`.

2. **Koneksi di Linux Mint:**
   - Hubungkan WiFi laptop/komputer Linux Mint Anda ke Nama WiFi/SSID yang dibuat oleh HP Anda.
   - Buka Menu Aplikasi di Linux Mint (logo kiri bawah).
   - Cari aplikasi bernama **"PdaNet+ WiFi Direct"** dan buka.
   - Pilih **Aktifkan Koneksi**, lalu pastikan IP dan Port sesuai dengan yang ada di HP Anda (secara default `192.168.49.1:8000`).
   - Masukkan password Anda (untuk mengatur APT/terminal proxy jika diminta).
   - Selesai! Browser dan sistem Anda sekarang sudah terhubung ke internet.

3. **Cara Menonaktifkan:**
   - Saat Anda sudah tidak menggunakan WiFi PdaNet (misal ingin pindah ke WiFi Indihome / WiFi biasa), **WAJIB** menonaktifkan proxy agar internet bisa jalan di WiFi biasa.
   - Buka lagi aplikasi **"PdaNet+ WiFi Direct"** dari Menu.
   - Pilih **Nonaktifkan Koneksi (Reset Proxy)**.

## Komponen Skrip

- `pdanet.sh`: File inti berbasis Bash & Zenity yang menjalankan pengaturan proxy (Desktop via `gsettings`, APT via `/etc/apt`, Profile via `/etc/profile.d`).
- `install.sh`: Skrip untuk memasukkan `pdanet.sh` ke dalam Menu Aplikasi Linux Mint.

## Catatan Tambahan

- Beberapa aplikasi tertentu (misalnya game atau aplikasi chat seperti Discord versi tertentu) kadang tidak menggunakan pengaturan Proxy Sistem. Proxy HTTP bawaan PdaNet+ optimal digunakan untuk Browsing (Chrome, Firefox), update sistem (apt), dan download.
- Skrip ini menggunakan dialog berbasis `Zenity` yang sudah otomatis terinstal di hampir seluruh versi Linux Mint (Cinnamon, MATE, XFCE).
