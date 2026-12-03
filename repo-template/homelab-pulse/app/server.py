#!/usr/bin/env python3
"""Homelab Pulse - Minimal HTTP health & system metrics endpoint."""
import json
import os
import platform
import shutil
import time
from http.server import BaseHTTPRequestHandler, HTTPServer

START_TIME = time.time()


def collect_metrics() -> dict:
    load1, load5, load15 = os.getloadavg()
    disk = shutil.disk_usage("/")
    return {
        "service": "homelab-pulse",
        "version": "1.2.0",
        "hostname": platform.node(),
        "uptime_seconds": round(time.time() - START_TIME, 1),
        "load_avg": [round(load1, 2), round(load5, 2), round(load15, 2)],
        "disk_free_gb": round(disk.free / (1024**3), 2),
    }


class PulseHandler(BaseHTTPRequestHandler):
    def _send_json(self, payload: dict, status: int = 200) -> None:
        body = json.dumps(payload, indent=2).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self) -> None:
        if self.path == "/health":
            self._send_json({"status": "ok"})
        elif self.path == "/metrics":
            self._send_json(collect_metrics())
        else:
            self._send_json({"error": "not found"}, status=404)


if __name__ == "__main__":
    port = int(os.environ.get("PORT", "8088"))
    print(f"Homelab Pulse listening on 0.0.0.0:{port}")
    HTTPServer(("0.0.0.0", port), PulseHandler).serve_forever()
