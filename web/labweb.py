#!/usr/bin/env python3
"""Painel do LinuxLab: enunciado, guia passo a passo e botões que rodam o
labctl, lado a lado com o terminal. Sem dependências: só stdlib."""
import html, json, pathlib, re, subprocess, http.server

STATE = pathlib.Path.home() / ".linuxlab"
LABS = pathlib.Path("/opt/labs")
LABCTL = "/usr/local/bin/labctl"
# só estes comandos podem ser disparados pela web, e o argumento só pode
# ser um número — nada do navegador chega a um shell
ACOES = {"passo", "verificar", "proximo", "resetar", "iniciar", "lista"}
NIVEIS = {"Beginner": "iniciante", "Intermediate": "intermediário", "Advanced": "avançado"}
ANSI = re.compile(r"\x1b\[([0-9;]*)m")
CORES = {"1": "b", "2": "d", "31": "r", "32": "g", "33": "y", "36": "c"}


def ansi2html(txt):
    saida, abertos, pos = [], 0, 0
    for m in ANSI.finditer(txt):
        saida.append(html.escape(txt[pos:m.start()]))
        pos = m.end()
        for cod in m.group(1).split(";"):
            if cod in ("", "0"):
                saida.append("</span>" * abertos)
                abertos = 0
            elif cod in CORES:
                saida.append('<span class="%s">' % CORES[cod])
                abertos += 1
    saida.append(html.escape(txt[pos:]))
    return "".join(saida) + "</span>" * abertos


def fmt(txt):
    """Texto do lab -> HTML: blocos de comando copiáveis, listas e `código`."""
    out, bloco, par = [], [], []
    item = re.compile(r"^\s*(\d+[.)]|[-*·])\s")

    def fecha_par():
        if par:
            out.append("<p>%s</p>" % re.sub(r"`([^`]+)`", r"<code>\1</code>",
                                            html.escape(" ".join(par))))
            par.clear()

    def fecha_bloco():
        if bloco:
            cmd = html.escape("\n".join(bloco))
            out.append('<pre class="cmd" data-cmd="%s">%s'
                       '<button class="cp" title="copiar">⧉</button></pre>'
                       % (cmd, cmd))
            bloco.clear()

    anterior_vazia = True
    for linha in txt.splitlines():
        comando = len(linha) - len(linha.lstrip(" ")) >= 4 and linha.strip()
        if comando and (bloco or anterior_vazia):
            fecha_par()
            bloco.append(linha.strip())
        elif linha.strip():
            fecha_bloco()
            if item.match(linha):
                fecha_par()
            par.append(linha.strip())
        else:
            fecha_bloco()
            fecha_par()
        anterior_vazia = not linha.strip()
    fecha_bloco()
    fecha_par()
    return "".join(out)


def ler(p, padrao=""):
    try:
        return p.read_text()
    except OSError:
        return padrao


def indice(lab):
    try:
        return json.loads(ler(LABS / lab / "index.json"))
    except ValueError:
        return {}


def passos(lab):
    """[(titulo, texto)] dos passos do lab."""
    return [(f"{n} · {p['title']}", ler(LABS / lab / p["text"]))
            for n, p in enumerate(indice(lab).get("details", {}).get("steps", []), 1)]


def estado():
    cur = ler(STATE / "atual").strip()
    feitos = set(ler(STATE / "concluidos").split())
    labs = []
    for d in sorted(p for p in LABS.iterdir() if p.is_dir() and p.name[0].isdigit()):
        meta = indice(d.name)
        labs.append({"id": d.name, "n": d.name.split("-")[0],
                     "titulo": meta.get("title", d.name),
                     "nivel": NIVEIS.get(meta.get("difficulty"), ""),
                     "feito": d.name in feitos})
    ps = passos(cur) if cur else []
    try:
        i = int(ler(STATE / f"passo-{cur}", "0").strip() or 0)
    except ValueError:
        i = 0
    return {
        "lab": cur,
        "dir": f"~/workspace/lab{cur.split('-')[0]}" if cur else "",
        "titulo": next((l["titulo"] for l in labs if l["id"] == cur), ""),
        "labs": labs,
        "feitos": len(feitos & {l["id"] for l in labs}),
        "total": len(labs),
        "passo": i,
        "passos": [t for t, _ in ps],
        "corpo": fmt(ps[i - 1][1]) if 1 <= i <= len(ps) else "",
        "titulo_passo": ps[i - 1][0] if 1 <= i <= len(ps) else "",
        "brief": fmt(ler(LABS / cur / "intro.md")) if cur else
                 "<p>Escolha um laboratório acima para começar.</p>",
    }


def roda(acao, arg):
    if acao not in ACOES or (arg and not re.fullmatch(r"\d{1,2}", arg)):
        return "comando não permitido"
    cmd = [LABCTL, acao] + ([arg] if arg else [])
    try:
        r = subprocess.run(cmd, capture_output=True, text=True, timeout=180)
        return (r.stdout + r.stderr) or "(sem saída)"
    except subprocess.TimeoutExpired:
        return "o comando demorou demais e foi interrompido"


PAGE = r"""<!doctype html><html lang="pt-br"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>LinuxLab</title>
<style>
 :root{--bg:#0b0e14;--pane:#0f141c;--card:#131a24;--line:#1f2733;--fg:#c9d1d9;
   --dim:#7d8795;--az:#58a6ff;--vd:#3fb950;--vm:#e3b341;--vr:#f85149}
 *{box-sizing:border-box}
 body{margin:0;height:100vh;display:flex;flex-direction:column;background:var(--bg);
   color:var(--fg);font:14px/1.65 ui-monospace,SFMono-Regular,Menlo,monospace}
 header{display:flex;align-items:center;gap:14px;padding:9px 14px;
   background:var(--pane);border-bottom:1px solid var(--line)}
 .logo{font-weight:700;color:var(--az);letter-spacing:.1em}
 a{color:var(--dim);text-decoration:none} a:hover{color:var(--az)}
 .bar{flex:1;max-width:260px;height:7px;background:#1b222c;border-radius:4px;overflow:hidden}
 .bar i{display:block;height:100%;background:var(--vd);transition:width .4s}
 .wrap{flex:1;display:flex;min-height:0}
 aside{width:44%;min-width:340px;overflow:auto;padding:14px;border-right:1px solid var(--line)}
 main{flex:1;min-width:0}
 iframe{border:0;width:100%;height:100%;display:block}
 #labs{display:flex;flex-wrap:wrap;gap:6px;margin-bottom:12px}
 .chip{padding:3px 9px;border:1px solid var(--line);border-radius:20px;cursor:pointer;
   background:var(--card);color:var(--dim);font-size:12px}
 .chip:hover{border-color:var(--az);color:var(--fg)}
 .chip.on{border-color:var(--az);color:var(--az)}
 .chip.ok{color:var(--vd);border-color:#1d3b28}
 .card{background:var(--card);border:1px solid var(--line);border-left:3px solid var(--az);
   border-radius:6px;padding:12px 14px;margin-bottom:12px}
 .card h2{font-size:14px;margin:0 0 8px;color:#e6edf3}
 .lbl{font-size:11px;color:var(--dim);text-transform:uppercase;letter-spacing:.1em}
 ol.ps{list-style:none;margin:0 0 12px;padding:0;font-size:13px}
 ol.ps li{padding:3px 8px;border-radius:4px;cursor:pointer;color:var(--dim)}
 ol.ps li:hover{background:#18202b;color:var(--fg)}
 ol.ps li.ok{color:var(--vd)} ol.ps li.cur{background:#18202b;color:var(--az)}
 p{margin:0 0 8px} code{background:#1b222c;padding:1px 5px;border-radius:3px;color:#e6edf3}
 pre.cmd{position:relative;background:#070a0f;border:1px solid var(--line);border-radius:5px;
   padding:9px 34px 9px 11px;margin:0 0 10px;white-space:pre-wrap;color:#9ad1ff}
 .cp{position:absolute;top:5px;right:5px;background:none;border:0;color:var(--dim);
   cursor:pointer;font-size:14px}
 .cp:hover{color:var(--az)}
 .x{position:sticky;top:0;float:right;background:none;border:0;color:var(--dim);
   cursor:pointer;font-size:18px;line-height:1}
 .x:hover{color:var(--fg)}
 #pasta{margin-bottom:10px} #pasta .lbl{display:block;margin-bottom:4px}
 .acoes{display:flex;flex-wrap:wrap;gap:7px;margin-bottom:12px}
 button.a{background:#1b2430;color:var(--fg);border:1px solid var(--line);border-radius:5px;
   padding:7px 12px;cursor:pointer;font:inherit;font-size:13px}
 button.a:hover{border-color:var(--az)} button.a.p{background:#17311f;border-color:#2b5e3b}
 button.a:disabled{opacity:.5;cursor:wait}
 #saida{position:relative;position:sticky;bottom:-14px;background:#070a0f;border:1px solid var(--line);
   border-radius:6px;padding:10px 12px;white-space:pre-wrap;max-height:34vh;overflow:auto;
   display:none;box-shadow:0 -10px 24px rgba(0,0,0,.55)}
 details{margin-bottom:12px} summary{cursor:pointer;color:var(--dim)}
 .b{font-weight:700}.d{color:var(--dim)}.r{color:var(--vr)}.g{color:var(--vd)}
 .y{color:var(--vm)}.c{color:var(--az)}
 #toast{position:fixed;left:50%;bottom:18px;transform:translateX(-50%);z-index:9;
   background:#1b2430;border:1px solid var(--az);border-radius:6px;padding:8px 14px;
   opacity:0;transition:opacity .2s;pointer-events:none}
 #toast.on{opacity:1}
 @media(max-width:900px){.wrap{flex-direction:column}aside{width:auto;min-width:0;
   border-right:0;border-bottom:1px solid var(--line);max-height:55vh}main{min-height:45vh}}
</style>
<header>
  <span class="logo">■ LinuxLab</span>
  <span id="atual" class="d">—</span>
  <div class="bar"><i id="barra" style="width:0"></i></div>
  <span id="prog" class="d">0/0</span>
  <a id="nova" class="d" target="_blank" title="abrir o terminal em outra aba">⧉ terminal</a>
</header>
<div class="wrap">
  <aside>
    <div id="labs"></div>
    <div class="acoes">
      <button class="a p" data-acao="passo">✓ conferir passo</button>
      <button class="a" data-acao="verificar">⚑ verificar lab</button>
      <button class="a" data-acao="proximo">→ próximo lab</button>
      <button class="a" data-acao="resetar" data-conf="1">↻ resetar</button>
    </div>
    <div id="pasta"></div>
    <ol class="ps" id="passos"></ol>
    <div class="card" id="passo"></div>
    <details id="det"><summary>enunciado completo</summary><div id="brief"></div></details>
    <div id="saida"></div>
  </aside>
  <main><iframe id="term"></iframe></main>
</div>
<div id="toast"></div>
<script>
const $ = s => document.querySelector(s);
const TERM = "http://" + location.hostname + ":7681";
$("#term").src = TERM; $("#nova").href = TERM;
let ultimo = "", labAnterior = null;

function pinta(s){
  $("#atual").textContent = s.lab ? s.lab + " · " + s.titulo : "nenhum lab iniciado";
  $("#prog").textContent = s.feitos + "/" + s.total;
  $("#barra").style.width = (s.total ? s.feitos / s.total * 100 : 0) + "%";
  $("#labs").innerHTML = s.labs.map(l =>
    `<span class="chip ${l.feito ? "ok" : ""} ${l.id === s.lab ? "on" : ""}"
       data-acao="iniciar" data-arg="${l.n}" title="${l.titulo} (${l.nivel})"
       >${l.feito ? "✔ " : ""}${l.n}</span>`).join("");
  $("#passos").innerHTML = s.passos.map((t, i) =>
    `<li class="${i + 1 < s.passo ? "ok" : ""} ${i + 1 === s.passo ? "cur" : ""}"
        data-acao="passo" data-arg="${i + 1}">${i + 1 < s.passo ? "✔" : i + 1 === s.passo ? "▸" : "·"} ${t}</li>`).join("");
  $("#passo").style.display = s.corpo ? "" : "none";
  $("#passo").innerHTML = s.corpo
    ? `<div class="lbl">passo ${s.passo}/${s.passos.length}</div>
       <h2>${s.titulo_passo}</h2>${s.corpo}` : "";
  $("#pasta").style.display = s.dir ? "" : "none";
  $("#pasta").innerHTML = s.dir
    ? `<span class="lbl">pasta do lab</span>
       <pre class="cmd" data-cmd="cd ${s.dir}">cd ${s.dir}<button class="cp" title="copiar">⧉</button></pre>`
    : "";
  $("#brief").innerHTML = s.brief;
  if(s.lab !== labAnterior){ labAnterior = s.lab; $("#det").open = !s.corpo; }
}

async function carrega(){
  const r = await fetch("/api/state"), t = await r.text();
  if(t !== ultimo){ ultimo = t; pinta(JSON.parse(t)); }
}

async function manda(acao, arg){
  const bs = document.querySelectorAll("button.a");
  bs.forEach(b => b.disabled = true);
  const r = await fetch("/api/cmd", {method:"POST",
    body: JSON.stringify({acao: acao, arg: arg || ""})});
  const j = await r.json();
  let txt = j.saida;
  if(acao === "passo")
    txt = txt.split("\n").filter(l => /[✔✘↳]/.test(l)).join("\n");
  const s = $("#saida");
  s.style.display = txt.trim() ? "block" : "none";
  s.innerHTML = `<button class="x" title="fechar">×</button>`
    + `<span class="d">$ labctl ${acao} ${arg || ""}</span>\n` + txt;
  s.scrollTop = s.scrollHeight;
  s.scrollIntoView({behavior:"smooth", block:"nearest"});
  bs.forEach(b => b.disabled = false);
  ultimo = ""; carrega();
}

function aviso(txt){
  const e = $("#toast");
  e.textContent = txt; e.classList.add("on");
  clearTimeout(e._t); e._t = setTimeout(() => e.classList.remove("on"), 2800);
}

// fora de https/localhost não existe navigator.clipboard: cai no textarea
function copia(txt){
  const alt = () => { const t = document.createElement("textarea");
    t.value = txt; document.body.append(t); t.select();
    document.execCommand("copy"); t.remove(); };
  if(navigator.clipboard) navigator.clipboard.writeText(txt).catch(alt); else alt();
}

document.addEventListener("click", e => {
  const cp = e.target.closest(".cp");
  if(cp){ copia(cp.parentElement.dataset.cmd);
          cp.textContent = "✔"; setTimeout(() => cp.textContent = "⧉", 1200);
          aviso("copiado · cole no terminal com Ctrl+Shift+V"); return; }
  if(e.target.closest(".x")){ $("#saida").style.display = "none"; return; }
  const el = e.target.closest("[data-acao]");
  if(!el) return;
  if(el.dataset.conf && !confirm("Recriar o lab atual do zero? Você perde o que fez nele."))
    return;
  manda(el.dataset.acao, el.dataset.arg);
});

carrega(); setInterval(carrega, 2500);
</script>"""


class H(http.server.BaseHTTPRequestHandler):
    def _envia(self, corpo, tipo="text/html; charset=utf-8"):
        corpo = corpo.encode()
        self.send_response(200)
        self.send_header("Content-Type", tipo)
        self.send_header("Content-Length", str(len(corpo)))
        self.end_headers()
        self.wfile.write(corpo)

    def do_GET(self):
        if self.path.startswith("/api/state"):
            self._envia(json.dumps(estado()), "application/json")
        else:
            self._envia(PAGE)

    def do_POST(self):
        if not self.path.startswith("/api/cmd"):
            return self._envia("{}", "application/json")
        n = int(self.headers.get("Content-Length") or 0)
        try:
            p = json.loads(self.rfile.read(n) or "{}")
        except ValueError:
            p = {}
        saida = roda(str(p.get("acao", "")), str(p.get("arg", "")))
        self._envia(json.dumps({"saida": ansi2html(saida)}), "application/json")

    def log_message(self, *a):
        pass


http.server.ThreadingHTTPServer.allow_reuse_address = True
http.server.ThreadingHTTPServer(("", 8088), H).serve_forever()
