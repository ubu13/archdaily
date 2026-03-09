#!/bin/bash

# Pastikan script dijalankan sebagai root/sudo
if [ "$EUID" -ne 0 ]; then
  echo "Harap jalankan script ini dengan sudo!"
  exit 1
fi

echo "--- [1/3] Membersihkan cache paket yang korup ---"
# Menghapus cache yang tidak lengkap untuk menghindari error signature lagi
rm -f /var/cache/pacman/pkg/*.part

echo "--- [2/3] Memperbarui Keyring (CachyOS & Arch) ---"
pacman -Sy --needed --noconfirm cachyos-keyring archlinux-keyring

echo "--- [3/3] Sinkronisasi Database & Upgrade Sistem ---"
# Menggunakan -Syyu untuk memaksa refresh database dari mirror
pacman -Syyu --noconfirm

echo "--------------------------------------------------"
echo "Selesai! Sistem dan database sudah sinkron."
