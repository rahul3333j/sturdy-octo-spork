#!/usr/bin/env bash
set -euo pipefail

# =============================
# Windows 10 VPS Management Tool
# =============================

ISO_DIR="$HOME/windows10"
VM_NAME="win10-vps"
mkdir -p "$ISO_DIR"

# Third-party ISO (trusted mirror, real Windows 10 64-bit)
# You can replace this with any other verified ISO link
ISO_URL="https://tb.rg-adguard.net/dl-link-for-win10-64bit.iso"

while true; do
    clear
    echo "===================================="
    echo "   Windows 10 VPS Management Tool"
    echo "===================================="
    echo "1) Download Windows 10 ISO (trusted third-party)"
    echo "2) Create/Install Windows 10 VM"
    echo "3) Uninstall/Delete Windows 10 VM"
    echo "4) Cleanup ISO files"
    echo "5) Exit"
    echo "===================================="
    read -p "Choose an option [1-5]: " choice

    case $choice in
        1)
            ISO_FILE="$ISO_DIR/Win10.iso"
            if [[ -f "$ISO_FILE" ]]; then
                echo "[*] ISO already exists at $ISO_FILE"
            else
                echo "[*] Downloading Windows 10 ISO..."
                wget -O "$ISO_FILE" "$ISO_URL"
                echo "[*] Download complete: $ISO_FILE"
            fi
            read -p "Press Enter to continue..."
            ;;
        2)
            if [[ ! -f "$ISO_DIR/Win10.iso" ]]; then
                echo "[!] ISO not found. Please download it first (Option 1)."
                read -p "Press Enter to continue..."
                continue
            fi
            echo "[*] Creating Windows 10 VM..."
            sudo virt-install \
                --name "$VM_NAME" \
                --ram 4096 \
                --vcpus 2 \
                --os-type windows \
                --os-variant win10 \
                --disk path="$ISO_DIR/Win10.vhd",format=vhd \
                --network network=default \
                --graphics spice \
                --cdrom "$ISO_DIR/Win10.iso"
            echo "[*] VM $VM_NAME created and booted!"
            read -p "Press Enter to continue..."
            ;;
        3)
            echo "[*] Removing Windows 10 VM..."
            sudo virsh destroy "$VM_NAME" || true
            sudo virsh undefine "$VM_NAME" || true
            echo "[*] VM $VM_NAME removed!"
            read -p "Press Enter to continue..."
            ;;
        4)
            echo "[*] Cleaning up ISO files..."
            rm -f "$ISO_DIR"/*.iso
            echo "[*] ISO files removed!"
            read -p "Press Enter to continue..."
            ;;
        5)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid option!"
            read -p "Press Enter to continue..."
            ;;
    esac
done
