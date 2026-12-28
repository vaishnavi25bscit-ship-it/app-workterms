#!/usr/bin/env node
/**
 * Tiny zero-dependency static server for the WORKTERMS web build.
 *
 *   node tools/serve_web.js            -> http://localhost:8081
 *   node tools/serve_web.js 9090       -> custom port
 *
 * Serves build/web, which includes the signed Android APK at
 * /downloads/WORKTERMS-v1.0.0-release.apk so the "Download Android APK"
 * button works straight from the browser.
 */
const http = require('http');
const fs = require('fs');
const os = require('os');
const path = require('path');

const projectRoot = path.resolve(__dirname, '..');
const webRoot = path.resolve(projectRoot, 'build', 'web');
const port = Number(process.argv[2] || process.env.PORT || 8081);
const host = process.env.HOST || '0.0.0.0';

const APK_NAME = 'WORKTERMS-v1.0.0-release.apk';
const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'application/javascript; charset=utf-8',
  '.mjs': 'application/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.map': 'application/json; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.svg': 'image/svg+xml',
  '.ico': 'image/x-icon',
  '.wasm': 'application/wasm',
  '.ttf': 'font/ttf',
  '.otf': 'font/otf',
  '.woff': 'font/woff',
  '.woff2': 'font/woff2',
  '.bin': 'application/octet-stream',
  '.apk': 'application/vnd.android.package-archive',
};

if (!fs.existsSync(path.join(webRoot, 'index.html'))) {
  console.error('No web build found at ' + webRoot);
  console.error('Run "flutter build web --release" first.');
  process.exit(1);
}

function sendFile(res, file, stat) {
  const ext = path.extname(file).toLowerCase();
  const isApk = ext === '.apk';
  res.writeHead(200, {
    'Content-Type': MIME[ext] || 'application/octet-stream',
    'Content-Length': stat.size,
    'Cache-Control': isApk ? 'no-store' : ext === '.html' ? 'no-cache' : 'public, max-age=3600',
    ...(isApk ? { 'Content-Disposition': `attachment; filename="${path.basename(file)}"` } : {}),
  });
  fs.createReadStream(file).pipe(res);
}

const server = http.createServer((req, res) => {
  let pathname;
  try {
    pathname = decodeURIComponent((req.url || '/').split('?')[0]);
  } catch (e) {
    res.writeHead(400);
    res.end('Bad request');
    return;
  }
  const startedAt = Date.now();
  res.on('finish', () => {
    const size = res.getHeader('Content-Length') || 0;
    console.log(
      '[' + new Date().toLocaleTimeString() + '] ' + req.method + ' ' + pathname +
        ' -> ' + res.statusCode + ' (' + size + ' bytes, ' + (Date.now() - startedAt) + ' ms)'
    );
  });

  if (req.method !== 'GET' && req.method !== 'HEAD') {
    res.writeHead(405, { Allow: 'GET, HEAD' });
    res.end('Method not allowed');
    return;
  }

  const candidate = path.resolve(webRoot, '.' + pathname);
  const insideRoot = candidate === webRoot || candidate.startsWith(webRoot + path.sep);

  let file = insideRoot ? candidate : null;
  if (file) {
    try {
      let stat = fs.statSync(file);
      if (stat.isDirectory()) {
        file = path.join(file, 'index.html');
        stat = fs.statSync(file);
      }
      sendFile(res, file, stat);
      return;
    } catch (e) {
      // Fall through to the SPA fallback below.
    }
  }

  // Flutter web is a single-page app: unknown non-asset paths load index.html.
  const ext = path.extname(pathname);
  if (!insideRoot || (ext && ext !== '.html')) {
    res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
    res.end('Not found');
    return;
  }
  const indexFile = path.join(webRoot, 'index.html');
  sendFile(res, indexFile, fs.statSync(indexFile));
});

server.on('error', (error) => {
  if (error.code === 'EADDRINUSE') {
    console.error('Port ' + port + ' is already in use. Try: node tools/serve_web.js ' + (port + 1));
  } else {
    console.error(error.message);
  }
  process.exit(1);
});

server.listen(port, host, () => {
  const apkPath = path.join(webRoot, 'downloads', APK_NAME);
  console.log('WORKTERMS web preview is running');
  console.log('  Local:   http://localhost:' + port);
  for (const list of Object.values(os.networkInterfaces())) {
    for (const net of list || []) {
      if (net.family === 'IPv4' && !net.internal) {
        console.log('  Network: http://' + net.address + ':' + port);
      }
    }
  }
  if (fs.existsSync(apkPath)) {
    const mb = (fs.statSync(apkPath).size / (1024 * 1024)).toFixed(2);
    console.log('  APK:     http://localhost:' + port + '/downloads/' + APK_NAME + ' (' + mb + ' MB)');
  } else {
    console.warn('  APK missing: ' + apkPath);
    console.warn('  Copy apk/workterms-1.0.0.apk into web/downloads/ and rebuild the web app.');
  }
  console.log('Press Ctrl+C to stop.');
});
