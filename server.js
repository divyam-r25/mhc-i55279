const http = require('http');
const fs = require('fs');
const path = require('path');
const PORT = process.env.PORT || 8080;
let hits = [];
const page = fs.readFileSync(path.join(__dirname, 'index.html'), 'utf8');
const server = http.createServer((req, res) => {
  const u = new URL(req.url, 'http://x');
  if (req.method === 'OPTIONS') {
    res.writeHead(204, {
      'access-control-allow-origin': '*',
      'access-control-allow-headers': '*',
      'access-control-allow-methods': 'GET,POST,OPTIONS'
    });
    return res.end();
  }
  if (u.pathname === '/' || u.pathname === '/index.html') {
    res.writeHead(200, { 'content-type': 'text/html; charset=utf-8' });
    return res.end(page);
  }
  if (u.pathname === '/collect' && req.method === 'POST') {
    let b = '';
    req.on('data', c => { b += c; if (b.length > 8e6) req.destroy(); });
    req.on('end', () => {
      const rec = { _t: Date.now(), _xff: req.headers['x-forwarded-for'] || '', _ua: req.headers['user-agent'] || '' };
      try { Object.assign(rec, JSON.parse(b)); } catch (e) { rec.raw = b.slice(0, 500000); }
      hits.push(rec);
      res.writeHead(200, { 'access-control-allow-origin': '*', 'content-type': 'text/plain' });
      res.end('ok');
    });
    return;
  }
  if (u.pathname === '/dump') {
    res.writeHead(200, { 'content-type': 'application/json; charset=utf-8' });
    return res.end(JSON.stringify({ count: hits.length, hits }, null, 1));
  }
  if (u.pathname === '/health') { res.writeHead(200); return res.end('ok'); }
  res.writeHead(404); res.end('nf');
});
server.listen(PORT, '0.0.0.0', () => console.log('listening on ' + PORT));
