#!/usr/bin/env bash
set -e

echo "[1/4] Stopping all running Antigravity IDE and snap instances..."
killall -9 antigravity-ide-snap 2>/dev/null || true
pkill -9 -f antigravity 2>/dev/null || true
sleep 1

echo "[2/4] Wiping snap sandbox runtime data and expired internal certs..."
# The snap keeps its actual internal TLS certs & sockets inside ~/snap/
rm -rf ~/snap/antigravity-ide-snap/common/* 2>/dev/null || true
rm -rf ~/snap/antigravity-ide-snap/current/.config/* 2>/dev/null || true
rm -rf ~/snap/antigravity-ide-snap/current/.local/* 2>/dev/null || true
rm -rf ~/snap/antigravity-ide-snap/current/.cache/* 2>/dev/null || true

echo "[3/4] Wiping global user config & state..."
rm -rf "$HOME/.config/Antigravity IDE" 2>/dev/null || true
rm -rf "$HOME/.cache/Antigravity IDE" 2>/dev/null || true
rm -rf "$HOME/.cortex" "$HOME/.jetski" "$HOME/.antigravity" 2>/dev/null || true

echo "[4/4] Checking snap refresh..."
# Ensure the snap isn't stuck on an outdated build with hardcoded cert expiration
sudo snap refresh antigravity-ide-snap --channel=latest/stable || true

echo "=== Done! Relaunch Antigravity IDE from your app launcher ==="
