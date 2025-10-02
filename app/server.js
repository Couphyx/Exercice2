const http = require('http');
const fs = require('fs');
const path = require('path');
const port = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  if (req.url === '/status') {
    const p = path.join(__dirname, 'status.html');
    if (fs.existsSync(p)) {
      res.writeHead(200, {'Content-Type':'text/html'});
      res.end(fs.readFileSync(p));
      return;
    }
  }
  res.writeHead(200, {'Content-Type':'text/plain'});
  res.end('Hello from demo app');
});

server.listen(port, () => console.log('App running on port', port));
