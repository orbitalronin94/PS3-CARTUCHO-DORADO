#!/usr/bin/env python3
"""Read-only local HTTP server for the pinned PS3Xploit Flash Writer 4.93 files.

Run this script from the directory containing index.html and flash493.P3T.
The PS3 and this device must be on the same trusted local network.
"""
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import socket

ROOT = Path(__file__).resolve().parent
PORT = 8000

class FlashWriterHandler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(ROOT), **kwargs)

    def guess_type(self, path):
        if path.lower().endswith(".p3t"):
            return "application/octet-stream"
        return super().guess_type(path)

    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

if not (ROOT / "index.html").is_file() or not (ROOT / "flash493.P3T").is_file():
    raise SystemExit("ERROR: index.html or flash493.P3T missing from this folder")

print("PS3Xploit Flash Writer 4.93 — local read-only server")
print("Serving:", ROOT)
print("Port:", PORT)
print("Find this device's LAN IPv4 address with: ip -4 addr show")
print("On the PS3 browser open: http://PHONE_LAN_IP:8000/index.html")
print("Keep both devices on the same trusted Wi-Fi/hotspot. Press Ctrl+C to stop.")
server = ThreadingHTTPServer(("0.0.0.0", PORT), FlashWriterHandler)
try:
    server.serve_forever()
except KeyboardInterrupt:
    print("\nServer stopped.")
finally:
    server.server_close()
