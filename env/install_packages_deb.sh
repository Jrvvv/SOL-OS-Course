#!/bin/bash

set -e

echo "Installing packages for Debian/Ubuntu..."

sudo apt update
sudo apt install -y \
    build-essential \
    curl \
    git \
    iasl \
    libsdl2-dev \
    make \
    nasm \
    uuid-dev \
    xxd \
    zip \
    llvm \
    gcc \
    gdb-multiarch \
    qemu \
    qemu-system-x86 \
    seabios \
    vgabios

# Check NASM version
nasm_version=$(nasm -v | grep -oP '(?<=version )[\d.]+')
echo "Installed NASM version: $nasm_version"

git clone git@github.com:acidanthera/OpenCorePkg.github

git clone https://sed.ispras.ru/git/oscourse-2025-hse4 -b lab1 oscourse
