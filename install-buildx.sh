#!/bin/bash

echo "🔍 Mengecek arsitektur sistem..."
ARCH=$(uname -m)

# Tentukan arsitektur yang sesuai untuk buildx
if [[ "$ARCH" == "x86_64" ]]; then
    PLATFORM="amd64"
elif [[ "$ARCH" == "aarch64" ]]; then
    PLATFORM="arm64"
else
    echo "❌ Arsitektur tidak dikenali: $ARCH"
    exit 1
fi

echo "✅ Arsitektur terdeteksi: $ARCH ($PLATFORM)"

# Hapus buildx lama jika ada
echo "🧹 Menghapus plugin buildx lama (jika ada)..."
rm -f ~/.docker/cli-plugins/docker-buildx

# Buat folder plugin jika belum ada
mkdir -p ~/.docker/cli-plugins

# Unduh versi terbaru buildx
BUILDX_VERSION="v0.14.1"
DOWNLOAD_URL="https://github.com/docker/buildx/releases/download/${BUILDX_VERSION}/buildx-${BUILDX_VERSION}.linux-${PLATFORM}"
DESTINATION="$HOME/.docker/cli-plugins/docker-buildx"

echo "⬇️  Mengunduh Docker Buildx versi $BUILDX_VERSION untuk $PLATFORM..."
curl -SL "$DOWNLOAD_URL" -o "$DESTINATION"

# Berikan permission executable
chmod +x "$DESTINATION"

# Cek versi
echo "✅ Instalasi selesai. Versi yang terpasang:"
docker buildx version

