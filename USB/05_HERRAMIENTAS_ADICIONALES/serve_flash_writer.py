#!/usr/bin/env python3
"""Serve the pinned PS3 Flash Writer files to devices on the same LAN."""
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import argparse

HERE = Path(__file__).resolve().parent
DEFAULT_ROOT = HERE / "FLASH_WRITER_493"

class Handler(SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

def main():
    parser = argparse.ArgumentParser(description="Local PS3 Flash Writer HTTP server")
    parser.add_argument("--host", default="0.0.0.0")
    parser.add_argument("--port", type=int, default=8000)
    parser.add_argument("--directory", default=str(DEFAULT_ROOT))
    args = parser.parse_args()
    root = Path(args.directory).resolve()
    if not (root / "index.html").is_file() or not (root / "flash493.P3T").is_file():
        raise SystemExit(f"Flash Writer files missing from {root}")
    server = ThreadingHTTPServer((args.host, args.port),
        partial(Handler, directory=str(root)))
    print(f"Flash Writer available on http://<IP-DEL-MOVIL>:{args.port}/")
    print(f"Serving: {root}")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nStopping server...")
    finally:
        server.server_close()

if __name__ == "__main__":
    main()
