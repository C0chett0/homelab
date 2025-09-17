#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$(dirname "$0")/../images"
cd "$(dirname "$0")/../images"

echo "[1/6] Proxmox VE"
PVE_ISO="proxmox-ve_9.0-2.iso"
wget -N "https://enterprise.proxmox.com/iso/${PVE_ISO}" || wget -N "https://cdn.proxmox.com/iso/${PVE_ISO}"
echo "228f948ab0b38a95bf41236aa8ffa6f4854add41142a49f5ed49d2511f9e0b6b  ${PVE_ISO}" | sha256sum -c -

echo "[2/6] Proxmox Backup Server"
PBS_ISO="proxmox-backup-server_4.0-1.iso"
wget -N "https://enterprise.proxmox.com/iso/${PBS_ISO}" || wget -N "https://cdn.proxmox.com/iso/${PBS_ISO}"
echo "208607b27d186c282fc9340df9a9fed419cf4c78d67e5e7c877a5cda30aa2603  ${PBS_ISO}" | sha256sum -c -

echo "[3/6] TrueNAS SCALE"
TRUENAS_VER="25.04.2.3"
TRUENAS_ISO="TrueNAS-SCALE-${TRUENAS_VER}.iso"
wget -N "https://download.truenas.com/TrueNAS-SCALE/${TRUENAS_VER}/${TRUENAS_ISO}"
echo "2d8cdc4e6c41730d18ac2864a3dee7b36e54023098c254a1ca7ee1a7ff652297  ${TRUENAS_ISO}" | sha256sum -c -

echo "[4/6] Debian netinst (sha512 vérifier)"
DEBIAN_DIR="https://cdimage.debian.org/debian-cd/current/amd64/iso-cd"
wget -N "${DEBIAN_DIR}/SHA512SUMS" "${DEBIAN_DIR}/SHA512SUMS.sign"
DEBIAN_ISO=$(curl -s "${DEBIAN_DIR}/" | grep -o 'debian-[0-9.]*-amd64-netinst\.iso' | head -n1)
wget -N "${DEBIAN_DIR}/${DEBIAN_ISO}"
grep " ${DEBIAN_ISO}$" SHA512SUMS | sha512sum -c -

echo "[5/6] Home Assistant OS (KVM/Proxmox qcow2)"
HA_URL=$(curl -s https://api.github.com/repos/home-assistant/operating-system/releases/latest  | grep browser_download_url | grep 'haos_ova-.*\.qcow2\.xz"' | cut -d '"' -f 4)
wget -N "${HA_URL}"

echo "[6/6] Memtest86+ (si disponible)"
wget -N "https://www.memtest.org/download/v7.0/mt86plus_7.0.iso.zip" || true

echo "OK."
