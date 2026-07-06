#!/bin/bash
# PdaNet+ WiFi Direct Proxy Configurator untuk Linux Mint
# Dibuat untuk memudahkan koneksi internet dari PdaNet+ via WiFi Hotspot

# Pastikan dijalankan dari terminal atau GUI
if ! command -v zenity &> /dev/null; then
    echo "Zenity tidak ditemukan. Silakan jalankan: sudo apt install zenity"
    exit 1
fi

# Tampilkan menu utama
ACTION=$(zenity --list --radiolist \
    --title="PdaNet+ WiFi Direct (Linux Mint)" \
    --text="Pilih tindakan:" \
    --column="Pilih" --column="Aksi" \
    TRUE "Aktifkan Koneksi (Set Proxy)" \
    FALSE "Nonaktifkan Koneksi (Reset Proxy)" \
    --width=400 --height=250)

if [ -z "$ACTION" ]; then
    # User membatalkan
    exit 0
fi

if [ "$ACTION" = "Aktifkan Koneksi (Set Proxy)" ]; then
    # Minta IP dan Port
    PARAMS=$(zenity --forms --title="Konfigurasi Proxy PdaNet+" \
        --text="Masukkan IP dan Port dari aplikasi PdaNet+ di Android:\n(Biasanya muncul setelah Anda mengaktifkan WiFi Direct Hotspot)" \
        --add-entry="IP Address" \
        --add-entry="Port" \
        --separator="," \
        --entry-text="192.168.49.1" "8000")
        
    if [ -z "$PARAMS" ]; then
        exit 0
    fi
    
    IP=$(echo "$PARAMS" | cut -d',' -f1)
    PORT=$(echo "$PARAMS" | cut -d',' -f2)
    
    # Validasi input (sederhana)
    if [ -z "$IP" ] || [ -z "$PORT" ]; then
        zenity --error --text="IP dan Port tidak boleh kosong!"
        exit 1
    fi

    # Set proxy untuk Desktop Environment (Cinnamon/GNOME/MATE)
    gsettings set org.gnome.system.proxy mode 'manual'
    gsettings set org.gnome.system.proxy.http host "$IP"
    gsettings set org.gnome.system.proxy.http port "$PORT"
    gsettings set org.gnome.system.proxy.https host "$IP"
    gsettings set org.gnome.system.proxy.https port "$PORT"
    gsettings set org.gnome.system.proxy ignore-hosts "['localhost', '127.0.0.0/8', '::1']"
    
    # Set proxy untuk APT (Update/Install sistem) dan Terminal secara global
    # Menggunakan pkexec untuk meminta password root via GUI
    pkexec env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY bash -c "
        cat > /etc/apt/apt.conf.d/99pdanet-proxy <<EOF
Acquire::http::Proxy \"http://$IP:$PORT/\";
Acquire::https::Proxy \"http://$IP:$PORT/\";
EOF
        cat > /etc/profile.d/pdanet-proxy.sh <<EOF
export http_proxy=\"http://$IP:$PORT/\"
export https_proxy=\"http://$IP:$PORT/\"
export ftp_proxy=\"http://$IP:$PORT/\"
export no_proxy=\"localhost,127.0.0.1,::1\"
EOF
    "
    
    # Periksa apakah pkexec berhasil
    if [ $? -eq 0 ]; then
        zenity --info --title="Berhasil" \
            --text="<b>Koneksi PdaNet+ Berhasil Diaktifkan!</b>\n\nProxy telah diset ke: <b>$IP:$PORT</b>\n\n- Browser (Firefox, Chrome, dll) akan langsung terkoneksi.\n- Sistem Update (APT) juga sudah dialihkan ke proxy.\n- Buka terminal baru agar efek proxy berjalan di command line.\n\n<i>Catatan: Pastikan Anda sudah terhubung ke WiFi PdaNet dari HP Anda.</i>" \
            --width=450
    else
        zenity --error --text="Terjadi kesalahan saat menyimpan pengaturan sistem (APT/Profile). Proxy desktop mungkin sudah aktif, tapi proxy sistem gagal diset."
    fi

elif [ "$ACTION" = "Nonaktifkan Koneksi (Reset Proxy)" ]; then
    # Reset proxy Desktop Environment
    gsettings set org.gnome.system.proxy mode 'none'
    
    # Reset proxy APT dan Profile
    pkexec env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY bash -c "
        rm -f /etc/apt/apt.conf.d/99pdanet-proxy
        rm -f /etc/profile.d/pdanet-proxy.sh
    "
    
    if [ $? -eq 0 ]; then
        zenity --info --title="Berhasil" \
            --text="<b>Proxy PdaNet+ telah dinonaktifkan.</b>\n\nKoneksi internet kembali normal (tanpa proxy)." \
            --width=400
    else
        zenity --error --text="Terjadi kesalahan saat menghapus konfigurasi sistem."
    fi
fi
