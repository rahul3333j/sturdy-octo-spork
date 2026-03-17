#!/usr/bin/env bash
set -e

ISO_DIR="$HOME/windows10"
VM_NAME="win10-vps"
mkdir -p "$ISO_DIR"

while true; do
    clear
    echo "===================================="
    echo "   Windows 10 VPS Management Tool"
    echo "===================================="
    echo "1) Download Windows 10 ISO (official eval)"
    echo "2) Create/Install Windows 10 VM"
    echo "3) Uninstall/Delete Windows 10 VM"
    echo "4) Cleanup ISO files"
    echo "5) Exit"
    echo "===================================="
    read -p "Choose an option [1-5]: " choice

    case $choice in
        1)
            echo "[*] Downloading Windows 10 ISO..."
            # Example placeholder URL: replace with working direct link
            ISO_URL="https://software-download.microsoft.com/db/Win10_23H2_English_x64.iso?t=XXXXX"
            ISO_FILE="$ISO_DIR/Win10.iso"
            wget -O "$ISO_FILE" "$ISO_URL"
            echo "[*] ISO downloaded at $ISO_FILE"
            read -p "Press Enter to continue..."
            ;;
        2)
            echo "[*] Creating Windows 10 VM..."
            # Adjust RAM, CPU as needed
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
