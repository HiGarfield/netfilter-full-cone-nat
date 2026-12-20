#!/bin/bash
set -e

PKG_DIR="$(pwd)"
PKG_NAME=fullconenat
PKG_VERSION=1.0
DST_DIR="/usr/src/${PKG_NAME}-${PKG_VERSION}"

rm -rf "${DST_DIR}"
cp -a "${PKG_DIR}" "${DST_DIR}"

dkms install -m "${PKG_NAME}" -v "${PKG_VERSION}"
