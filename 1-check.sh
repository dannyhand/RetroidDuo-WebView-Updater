# Checks everything, installs nothing. Result: Download/webview-swap-log.txt
F=$(find /sdcard/Download/ -name webview-updater-engine.txt 2>/dev/null|head -n 1);[ -f "$F" ]&&sh "$F" check||echo "Unzip this kit into Download first">/sdcard/Download/webview-swap-log.txt
