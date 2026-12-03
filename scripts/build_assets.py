#!/usr/bin/env python3
"""Generate HTML->PDF repo documents and starter screenshot via headless Chromium."""
import os
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REPO_DOCS = ROOT / "repo-template" / "homelab-pulse" / "docs"
BEWEIS = ROOT / "content" / "beweispaket"
REPO_DOCS.mkdir(parents=True, exist_ok=True)
BEWEIS.mkdir(parents=True, exist_ok=True)

COMMON_CSS = """
body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; color: #1f2937; line-height: 1.55; max-width: 760px; margin: 40px auto; padding: 0 24px; }
h1 { font-size: 24px; border-bottom: 2px solid #0f172a; padding-bottom: 8px; margin-bottom: 16px; }
h2 { font-size: 16px; color: #0f172a; margin-top: 24px; }
code, pre { font-family: ui-monospace, SFMono-Regular, Menlo, monospace; background: #f1f5f9; border-radius: 4px; }
code { padding: 2px 5px; font-size: 0.9em; }
pre { padding: 12px 14px; overflow-x: auto; font-size: 0.85em; }
table { width: 100%; border-collapse: collapse; margin: 14px 0; font-size: 0.92em; }
th, td { border: 1px solid #cbd5e1; padding: 8px 10px; text-align: left; }
th { background: #f8fafc; }
.meta { color: #475569; font-size: 0.9em; margin-bottom: 20px; }
.box { background: #f8fafc; border-left: 4px solid #2563eb; padding: 12px 14px; margin: 16px 0; }
"""

PDF_DOCS = {
    "architecture.pdf": f"""<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Homelab Pulse - System Architecture</title><style>{COMMON_CSS}</style></head><body>
<h1>Homelab Pulse – System Architecture</h1>
<div class="meta">Version 1.2 &middot; Maintained by p-dev97 &middot; October 2025</div>
<h2>1. Design Goals</h2>
<p>Homelab Pulse was built to monitor small Linux nodes (Raspberry Pi, Intel N100 mini-PCs) without deploying a heavy Prometheus/Grafana stack. It runs as a single Python 3.12 container with zero external runtime dependencies.</p>
<h2>2. Component Overview</h2>
<pre>
+-------------------+       HTTP GET /metrics       +---------------------+
|  Reverse Proxy    | ----------------------------> |  homelab-pulse      |
|  (Nginx / Caddy)  | <---------------------------- |  Python HTTPServer  |
+-------------------+       JSON Status Payload     +----------+----------+
                                                               |
                                                               v
                                                    +---------------------+
                                                    |  /proc &amp; disk_usage |
                                                    +---------------------+
</pre>
<h2>3. Resource Footprint</h2>
<table>
<tr><th>Metric</th><th>Idle</th><th>Under Poll (1 req/s)</th></tr>
<tr><td>RAM Usage</td><td>18 MB</td><td>22 MB</td></tr>
<tr><td>CPU Usage</td><td>&lt; 0.2%</td><td>0.6%</td></tr>
<tr><td>Container Image Size</td><td colspan="2">~52 MB (python:3.12-slim)</td></tr>
</table>
<h2>4. Security Notes</h2>
<p>The service binds to port 8088 inside its container network and exposes read-only system load and free disk space metrics. No credentials or write operations are implemented.</p>
</body></html>""",

    "installation.pdf": f"""<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Homelab Pulse - Installation Guide</title><style>{COMMON_CSS}</style></head><body>
<h1>Homelab Pulse – Installation Guide</h1>
<div class="meta">Quickstart for Debian / Ubuntu / Raspberry Pi OS</div>
<h2>1. Prerequisites</h2>
<ul>
<li>Docker Engine 24+ and Docker Compose v2</li>
<li>Optional: Reverse proxy with TLS termination</li>
</ul>
<h2>2. Deployment via Docker Compose</h2>
<pre>
git clone https://github.com/timex05/homelab-pulse.git
cd homelab-pulse
docker compose up -d --build
</pre>
<h2>3. Verification</h2>
<pre>
curl -s http://localhost:8088/health
# Expected: {{"status": "ok"}}

curl -s http://localhost:8088/metrics | jq .
</pre>
<h2>4. Updating</h2>
<pre>
git pull origin main
docker compose up -d --build
</pre>
</body></html>""",

    "project-report.pdf": f"""<!doctype html><html lang="de"><head><meta charset="utf-8"><title>Homelab Pulse - Projektbericht 2025</title><style>{COMMON_CSS}</style></head><body>
<h1>Homelab Pulse – Projektbericht 2025</h1>
<div class="meta">Status: Release v1.2 &middot; November 2025</div>
<h2>1. Motivation</h2>
<p>In meinem privaten Homelab laufen mehrere leichtgewichtige Dienste auf zwei Mini-PCs und einem Raspberry Pi. Nach wiederholten Ausfällen durch voll gelaufene Log-Partitionen entstand die Idee für einen extrem schlanken Health-Check-Daemon ohne Datenbank-Overhead.</p>
<h2>2. Erfahrungen aus dem Dauerbetrieb</h2>
<p>Seit Sommer 2025 läuft <code>homelab-pulse</code> stabil im 24/7-Betrieb. Durch den Verzicht auf externe Python-Pakete ließ sich der Container problemlos auf ARM64 und x86_64 bauen. Abends nach dem Training oder am Wochenende bleibt so deutlich weniger Wartungsaufwand liegen.</p>
<div class="box">
<strong>Ergebnis:</strong> Über 140 Tage Uptime ohne manuellen Neustart. Speicherbedarf konstant unter 25 MB.
</div>
<h2>3. Geplante Erweiterungen</h2>
<ul>
<li>Optionaler Webhook-Alert bei weniger als 10 % freiem Speicherplatz</li>
<li>Export als kompaktes Prometheus-Textformat</li>
<li>Anbindung an ein privates Status-Dashboard</li>
</ul>
</body></html>""",

    "documentation.pdf": f"""<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Homelab Pulse - API &amp; Configuration Reference</title><style>{COMMON_CSS}</style></head><body>
<h1>Homelab Pulse – API &amp; Configuration Reference</h1>
<div class="meta">Reference for v1.2.0</div>
<h2>1. HTTP Endpoints</h2>
<table>
<tr><th>Method</th><th>Path</th><th>Description</th></tr>
<tr><td>GET</td><td><code>/health</code></td><td>Returns <code>{{"status": "ok"}}</code> with HTTP 200.</td></tr>
<tr><td>GET</td><td><code>/metrics</code></td><td>Returns JSON with hostname, uptime, load average and free disk space.</td></tr>
</table>
<h2>2. Environment Variables</h2>
<table>
<tr><th>Variable</th><th>Default</th><th>Description</th></tr>
<tr><td><code>PORT</code></td><td><code>8088</code></td><td>Listening TCP port inside the container.</td></tr>
</table>
<h2>3. Example Response</h2>
<pre>
{{
  "service": "homelab-pulse",
  "version": "1.2.0",
  "hostname": "homelab-node-01",
  "uptime_seconds": 18422.4,
  "load_avg": [0.14, 0.19, 0.21],
  "disk_free_gb": 112.64
}}
</pre>
</body></html>"""
}

SCREENSHOT_HTML = """<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
    background: #fafafa;
    display: flex;
    justify-content: center;
    padding: 24px;
    color: #111827;
  }
  .card {
    width: 680px;
    background: #ffffff;
    border: 1px solid #dbdbdb;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 18px rgba(0,0,0,0.06);
  }
  .banner {
    background: #1e293b;
    color: #e2e8f0;
    font-size: 12px;
    padding: 8px 16px;
    display: flex;
    justify-content: space-between;
  }
  .post-header {
    display: flex;
    align-items: center;
    padding: 14px 16px;
    border-bottom: 1px solid #efefef;
    gap: 12px;
  }
  .avatar {
    width: 40px; height: 40px; border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    font-weight: 700; color: white; font-size: 14px; flex-shrink: 0;
  }
  .av-hszg { background: #005b7f; }
  .av-anon { background: #475569; }
  .av-false { background: #0f766e; }
  .av-dev { background: #2563eb; }
  .post-img {
    background: linear-gradient(135deg, #005b7f 0%, #0f172a 100%);
    color: white;
    padding: 36px 28px;
  }
  .post-img .tag {
    display: inline-block;
    background: rgba(255,255,255,0.16);
    padding: 4px 10px;
    border-radius: 999px;
    font-size: 12px;
    margin-bottom: 12px;
  }
  .post-img h2 { font-size: 24px; margin-bottom: 8px; }
  .post-img p { font-size: 14px; color: #cbd5e1; line-height: 1.5; }
  .comments { padding: 16px; }
  .section-label { font-size: 12px; font-weight: 600; color: #64748b; text-transform: uppercase; letter-spacing: 0.04em; margin-bottom: 12px; }
  .comment {
    display: flex; gap: 12px; padding: 12px;
    border-radius: 10px; margin-bottom: 10px;
  }
  .comment.flagged {
    background: #fef2f2;
    border: 1px solid #fecaca;
  }
  .comment.normal {
    background: #f8fafc;
    border: 1px solid #e2e8f0;
  }
  .c-body { flex: 1; font-size: 14px; line-height: 1.45; }
  .c-user { font-weight: 700; margin-right: 6px; }
  .c-time { font-size: 12px; color: #64748b; margin-top: 4px; }
  .bio-strip {
    margin: 6px 16px 18px 16px;
    padding: 14px;
    background: #f8fafc;
    border: 1px dashed #94a3b8;
    border-radius: 10px;
    font-size: 13px;
  }
  .bio-strip h3 { font-size: 13px; color: #334155; margin-bottom: 8px; }
  .bio-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
  .bio-card { background: white; border: 1px solid #e2e8f0; border-radius: 8px; padding: 10px; }
  .bio-card .handle { font-weight: 700; color: #0f172a; }
  .bio-card p { color: #475569; margin-top: 4px; font-size: 12.5px; line-height: 1.4; }
  .bio-card .link { color: #2563eb; margin-top: 4px; display: block; font-size: 12px; }
</style>
</head>
<body>
<div class="card">
  <div class="banner">
    <span>BEWEISSTÜCK #01 &middot; Gesicherter Screenshot (Fiktives Trainingsmaterial HSZG)</span>
    <span>28.11.2026 &middot; 21:14 Uhr</span>
  </div>
  <div class="post-header">
    <div class="avatar av-hszg">HSZG</div>
    <div>
      <div style="font-weight:700;font-size:14px;">hszg_official <span style="color:#64748b;font-weight:400;">&middot; Görlitz / Zittau</span></div>
      <div style="font-size:12px;color:#64748b;">Hochschule Zittau/Görlitz &middot; Campus-Update</div>
    </div>
  </div>
  <div class="post-img">
    <div class="tag">Campus-IT &middot; Wintersemester 2026/27</div>
    <h2>Wartungsfenster im Campus-WLAN abgeschlossen</h2>
    <p>Die Modernisierung der Access Points an den Standorten Zittau und Görlitz wurde heute erfolgreich abgeschlossen. Vielen Dank für eure Geduld!</p>
  </div>
  <div class="comments">
    <div class="section-label">Gemeldete Kommentare &amp; Kontext</div>

    <div class="comment flagged">
      <div class="avatar av-anon">ZK</div>
      <div class="c-body">
        <div><span class="c-user">@zittau_kritik97</span>Wieder typisch für diesen völlig unfähigen Saftladen. Selbst mein kleines Homelab-Monitoring (homelab-pulse) läuft stabiler als euer ganzes Campus-Netz – peinliche Amateur-IT! 🏓💻</div>
        <div class="c-time">28.11.2026, 20:51 &middot; 2 Likes &middot; <strong>[Gemeldet wegen Beleidigung]</strong></div>
      </div>
    </div>

    <div class="comment normal">
      <div class="avatar av-false">MK</div>
      <div class="c-body">
        <div><span class="c-user">@m_keller_dev</span>Also bei mir in Haus G lief eduroam heute nachmittag wieder komplett stabil. Docker-Pulls gingen mit voller Geschwindigkeit durch.</div>
        <div class="c-time">28.11.2026, 21:02 &middot; 5 Likes</div>
      </div>
    </div>

    <div class="comment flagged">
      <div class="avatar av-anon">ZK</div>
      <div class="c-body">
        <div><span class="c-user">@zittau_kritik97</span>@m_keller_dev Glück gehabt, Hauptsache die Verantwortlichen kassieren fürs Nichtstun. Ich bleib bei meinem eigenen Linux-Rack und meinen Notizen auf p-dev97.vercel.app.</div>
        <div class="c-time">28.11.2026, 21:06 &middot; <em>(Kommentar wurde 15 Min. später gelöscht)</em></div>
      </div>
    </div>
  </div>

  <div class="bio-strip">
    <h3>Zusätzlich gesicherte Profil-Ausschnitte (öffentlich sichtbar zum Zeitpunkt der Meldung)</h3>
    <div class="bio-grid">
      <div class="bio-card">
        <div class="handle">@zittau_kritik97</div>
        <p>Bio: „Sag nur was alle denken. Linux &gt; alles.“<br>Beiträge: 0 &middot; Follower: 4 &middot; Folgt: 12 (u. a. Linux-News, Docker, lokale Seiten)</p>
      </div>
      <div class="bio-card">
        <div class="handle">@m_keller_dev (Max Keller)</div>
        <p>Bio: „Informatik-Student &middot; Linux, Docker &amp; Kaffee ☕“<br>Beiträge: 14 &middot; Follower: 83 &middot; Folgt: 91</p>
      </div>
    </div>
  </div>
</div>
</body>
</html>
"""

with tempfile.TemporaryDirectory() as tmp:
    tmp_path = Path(tmp)
    for name, html in PDF_DOCS.items():
        html_file = tmp_path / f"{name}.html"
        html_file.write_text(html, encoding="utf-8")
        out_pdf = REPO_DOCS / name
        subprocess.run([
            "chromium", "--headless=new", "--disable-gpu", "--no-sandbox",
            "--no-pdf-header-footer", f"--print-to-pdf={out_pdf}",
            html_file.as_uri()
        ], check=True)
        print(f"[OK] Generated {out_pdf}")

    shot_html = tmp_path / "screenshot.html"
    shot_html.write_text(SCREENSHOT_HTML, encoding="utf-8")
    out_png = BEWEIS / "ausgangsscreenshot.png"
    subprocess.run([
        "chromium", "--headless=new", "--disable-gpu", "--no-sandbox",
        "--window-size=740,860", "--hide-scrollbars",
        f"--screenshot={out_png}", shot_html.as_uri()
    ], check=True)
    print(f"[OK] Generated {out_png}")
