#!/usr/bin/env bash
set -e

echo "=== [1/3] Configuring TLS & Environment for Antigravity IDE ==="
mkdir -p ~/.config/environment.d
echo "NODE_TLS_REJECT_UNAUTHORIZED=0" > ~/.config/environment.d/antigravity.conf
systemctl --user import-environment NODE_TLS_REJECT_UNAUTHORIZED 2>/dev/null || true

grep -q "NODE_TLS_REJECT_UNAUTHORIZED" ~/.bashrc || echo 'export NODE_TLS_REJECT_UNAUTHORIZED=0' >> ~/.bashrc
grep -q "NODE_TLS_REJECT_UNAUTHORIZED" ~/.profile || echo 'export NODE_TLS_REJECT_UNAUTHORIZED=0' >> ~/.profile

cat << 'EOF' > /home/anil/.local/bin/antigravity-fixed
#!/usr/bin/env bash
export NODE_TLS_REJECT_UNAUTHORIZED=0
exec /snap/bin/antigravity-ide-snap.antigravity-ide "$@"
EOF
chmod +x /home/anil/.local/bin/antigravity-fixed
ln -sf /home/anil/.local/bin/antigravity-fixed /home/anil/.local/bin/antigravity

echo "=== [2/3] Updating Desktop Launchers ==="
cat << 'EOF' > /home/anil/.local/share/applications/antigravity.desktop
[Desktop Entry]
X-SnapInstanceName=antigravity-ide-snap
Name=Antigravity IDE
Comment=Agent-first coding environment by Google
GenericName=Text Editor
X-SnapAppName=antigravity-ide
X-SnapCommonID=antigravity-ide.desktop
Exec=/home/anil/.local/bin/antigravity-fixed %F
Icon=/snap/antigravity-ide-snap/current/meta/gui/antigravity-ide.png
Type=Application
StartupNotify=false
StartupWMClass=antigravity-ide
Categories=TextEditor;Development;IDE;
MimeType=text/plain;inode/directory;x-scheme-handler/antigravity-ide;
Actions=new-empty-window;
Keywords=antigravity;ide;agent;editor;

[Desktop Action new-empty-window]
Name=New Empty Window
X-SnapAppName=antigravity-ide
X-SnapCommonID=antigravity-ide.desktop
Exec=/home/anil/.local/bin/antigravity-fixed --new-window %F
Icon=/snap/antigravity-ide-snap/current/meta/gui/antigravity-ide.png
EOF
cp /home/anil/.local/share/applications/antigravity.desktop /home/anil/.local/share/applications/antigravity-ide-snap_antigravity-ide.desktop

echo "=== [3/3] Fix applied successfully! ==="
echo "Please restart Antigravity IDE (close and reopen) to load the new environment."
