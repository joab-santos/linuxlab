#!/usr/bin/env python3
import html, pathlib, socketserver, http.server

STATE = pathlib.Path.home() / ".linuxlab" / "atual"
LABS = pathlib.Path("/opt/labs")

PAGE = """<!doctype html><meta charset="utf-8"><title>LinuxLab</title>
<style>
 html,body{margin:0;height:100%;background:#0b0e14;color:#c9d1d9;
   font:14px/1.6 ui-monospace,SFMono-Regular,Menlo,monospace}
 .wrap{display:flex;height:100%}
 .left{width:42%;min-width:320px;overflow:auto;padding:18px 22px;border-right:1px solid #1f2430}
 .right{flex:1}
 iframe{border:0;width:100%;height:100%}
 pre{white-space:pre-wrap;word-wrap:break-word;margin:0}
 h1{font-size:15px;color:#58a6ff;margin:0 0 12px;letter-spacing:.08em;text-transform:uppercase}
</style>
<div class="wrap">
  <div class="left"><h1>Instruções</h1><div id="b"><pre>carregando...</pre></div></div>
  <div class="right"><iframe src="http://localhost:7681"></iframe></div>
</div>
<script>
 async function r(){try{document.getElementById('b').innerHTML=await (await fetch('/brief')).text()}catch(e){}}
 r(); setInterval(r,5000);
</script>"""


class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path.startswith("/brief"):
            cur = STATE.read_text().strip() if STATE.exists() else ""
            f = LABS / cur / "brief.md"
            txt = f.read_text() if f.is_file() else \
                "Nenhum lab iniciado ainda.\n\nNo terminal ao lado:\n  labctl lista\n  labctl iniciar 1"
            body = ("<pre>" + html.escape(txt) + "</pre>").encode()
        else:
            body = PAGE.encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *a):
        pass


socketserver.TCPServer.allow_reuse_address = True
with socketserver.TCPServer(("", 8088), H) as s:
    s.serve_forever()
