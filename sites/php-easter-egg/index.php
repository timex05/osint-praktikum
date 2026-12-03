<?php
header('Content-Type: text/html; charset=utf-8');
header('X-Easter-Egg: PHP-Peter-Hans-Paul');
?>
<!doctype html>
<html lang="de">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>PHP – Peter Hans Paul</title>
  <style>
    body {
      margin: 0;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      background: #0f172a;
      color: #f8fafc;
      font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
      padding: 20px;
    }
    .box {
      max-width: 560px;
      width: 100%;
      background: #1e293b;
      border: 2px solid #777bb4;
      border-radius: 16px;
      padding: 36px 32px;
      text-align: center;
      box-shadow: 0 20px 50px rgba(0,0,0,0.45);
    }
    .php-badge {
      display: inline-block;
      background: #777bb4;
      color: #ffffff;
      font-weight: 800;
      font-size: 2.6rem;
      letter-spacing: 0.06em;
      padding: 12px 34px;
      border-radius: 999px;
      border: 3px solid #cbd5e1;
      margin-bottom: 22px;
      font-style: italic;
    }
    h1 { margin: 0 0 12px; font-size: 1.55rem; color: #e2e8f0; }
    .quote { font-size: 1.05rem; color: #a5b4fc; margin: 14px 0 22px; }
    .achievement {
      display: inline-block;
      background: #064e3b;
      color: #6ee7b7;
      border: 1px solid #10b981;
      padding: 8px 16px;
      border-radius: 8px;
      font-size: 0.92rem;
    }
    .meta { margin-top: 22px; font-size: 0.78rem; color: #94a3b8; }
  </style>
</head>
<body>
  <div class="box">
    <div class="php-badge">php</div>
    <h1>Peter Hans Paul</h1>
    <p class="quote">„PHP is not just a language. It's my identity.“</p>
    <div class="achievement">Achievement unlocked: Hello, World!</div>
    <div class="meta">Powered by PHP <?php echo htmlspecialchars(PHP_VERSION, ENT_QUOTES, 'UTF-8'); ?> &middot; OSINT-Praktikum Easter Egg</div>
  </div>
</body>
</html>
