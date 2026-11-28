const http = require('http');
const fs = require('fs');
const path = require('path');
const PORT = process.env.PORT || 8080;
let hits = [];
const page = fs.readFileSync(path.join(__dirname, 'index.html'), 'utf8');
const server = http.createServer((req, res) => {
  const u = new URL(req.url, 'http://x');
  const cors = {
    'access-control-allow-origin': '*',
    'access-control-allow-credentials': 'true',
    'access-control-allow-headers': '*',
    'access-control-allow-methods': 'GET,POST,OPTIONS'
  };
  if (req.method === 'OPTIONS') { res.writeHead(204, cors); return res.end(); }
  if (u.pathname === '/collect' && req.method === 'POST') {
    let b = '';
    req.on('data', c => { b += c; if (b.length > 16e6) req.destroy(); });
    req.on('end', () => {
      const rec = { _t: Date.now(), _xff: req.headers['x-forwarded-for'] || '', _ua: req.headers['user-agent'] || '', _ref: req.headers['referer'] || '' };
      try { Object.assign(rec, JSON.parse(b)); } catch (e) { rec.raw = b.slice(0, 800000); }
      hits.push(rec);
      res.writeHead(200, cors); res.end('ok');
    });
    return;
  }
  if (u.pathname === '/dump') {
    res.writeHead(200, Object.assign({ 'content-type': 'application/json; charset=utf-8' }, cors));
    return res.end(JSON.stringify({ count: hits.length, hits }, null, 1));
  }
  if (u.pathname === '/health') { res.writeHead(200, cors); return res.end('ok'); }
  if (u.pathname === '/favicon.ico') { res.writeHead(204); return res.end(); }
  // serve the (silent) trap page on every other path so lot-like URLs work
  res.writeHead(200, Object.assign({ 'content-type': 'text/html; charset=utf-8' }, cors));
  return res.end(page);
});
server.listen(PORT, '0.0.0.0', () => console.log('listening on ' + PORT));
