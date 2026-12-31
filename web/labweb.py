#!/usr/bin/env python3
"""Servidor do painel do LinuxLab: entrega o index.html, o estado dos labs e
roda o labctl a pedido dos botões. Sem dependências: só stdlib."""
import html, json, pathlib, re, subprocess, http.server

STATE = pathlib.Path.home() / ".linuxlab"
LABS = pathlib.Path("/opt/labs")
LABCTL = "/usr/local/bin/labctl"
# só estes comandos podem ser disparados pela web, e o argumento só pode
# ser um número — nada do navegador chega a um shell
ACOES = {"passo", "verificar", "resetar", "iniciar"}
NIVEIS = {"Beginner": "Iniciante", "Intermediate": "Intermediário", "Advanced": "Avançado"}
ANSI = re.compile(r"\x1b\[[0-9;]*m")
PAGINA = pathlib.Path(__file__).with_name("index.html")


def fmt(txt):
    """Texto do lab -> HTML: blocos de comando copiáveis, listas, `código` e **negrito**."""
    out, bloco, par, lista = [], [], [], []   # lista: tag da lista aberta, se houver
    item = re.compile(r"^(\d+[.)]|[-*])\s+")

    def fecha_lista():
        if lista:
            out.append(f"</{lista.pop()}>")

    def fecha_par():
        if not par:
            return
        txt = " ".join(par)
        par.clear()
        m = item.match(txt)
        corpo = re.sub(r"`([^`]+)`|\*\*([^*]+)\*\*",
                       lambda m: f"<code>{m[1]}</code>" if m[1] else f"<b>{m[2]}</b>",
                       html.escape(txt[m.end():] if m else txt))
        if not m:
            fecha_lista()
            out.append(f"<p>{corpo}</p>")
            return
        tag = "ol" if m[1][0].isdigit() else "ul"
        if lista != [tag]:
            fecha_lista()
            lista.append(tag)
            out.append(f"<{tag}>")
        out.append(f"<li>{corpo}</li>")

    def fecha_bloco():
        if bloco:
            fecha_lista()
            out.append('<div class="cmd"><pre>%s</pre><button data-copiar>Copiar</button></div>'
                       % html.escape("\n".join(bloco)))
            bloco.clear()

    anterior_vazia = True
    for linha in txt.splitlines():
        comando = len(linha) - len(linha.lstrip(" ")) >= 4 and linha.strip()
        if comando and (bloco or anterior_vazia):
            fecha_par()
            bloco.append(linha.strip())
        elif linha.strip():
            fecha_bloco()
            if item.match(linha.strip()):
                fecha_par()
            par.append(linha.strip())
        else:
            fecha_bloco()
            fecha_par()
        anterior_vazia = not linha.strip()
    fecha_bloco()
    fecha_par()
    fecha_lista()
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
    return [(p["title"], ler(LABS / lab / p["text"]))
            for p in indice(lab).get("details", {}).get("steps", [])]


def passo_atual(lab):
    """Número do passo em que o aluno está; 0 se ainda não começou."""
    try:
        return int(ler(STATE / f"passo-{lab}", "0"))
    except ValueError:
        return 0


def estado():
    cur = ler(STATE / "atual").strip()
    feitos = set(ler(STATE / "concluidos").split())
    labs = []
    for d in sorted(p for p in LABS.iterdir() if p.is_dir() and p.name[0].isdigit()):
        meta = indice(d.name)
        labs.append({"id": d.name, "n": d.name.split("-")[0],
                     "titulo": meta.get("title", d.name),
                     "nivel": NIVEIS.get(meta.get("difficulty"), ""),
                     "desafio": meta.get("type") == "challenge",
                     "passo": passo_atual(d.name),
                     "passos": len(meta.get("details", {}).get("steps", [])),
                     "tempo": meta.get("time", 0),
                     "descricao": meta.get("description", ""),
                     "feito": d.name in feitos})
    ps = passos(cur) if cur else []
    i = passo_atual(cur) or 1
    return {
        "lab": cur,
        "labs": labs,
        "feitos": len(feitos & {l["id"] for l in labs}),
        "total": len(labs),
        "passo": i,
        "passos": [t for t, _ in ps],
        "corpo": fmt(ps[i - 1][1]) if 1 <= i <= len(ps) else "",
        "brief": fmt(ler(LABS / cur / "intro.md")) if cur else "",
        "resumo": fmt(ler(LABS / cur / "finish.md")) if cur else "",
    }


def roda(acao, arg):
    """(deu certo?, saída em texto puro)"""
    if acao not in ACOES or (arg and not re.fullmatch(r"[0-9]{1,2}", arg)):
        return False, "erro: comando não permitido"
    cmd = [LABCTL, acao] + ([arg] if arg else [])
    try:
        r = subprocess.run(cmd, capture_output=True, text=True, timeout=180,
                           stdin=subprocess.DEVNULL)
        return r.returncode == 0, ANSI.sub("", r.stdout + r.stderr)
    except subprocess.TimeoutExpired:
        return False, "erro: o comando demorou demais e foi interrompido"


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
            self._envia(PAGINA.read_text())

    def do_POST(self):
        if not self.path.startswith("/api/cmd"):
            return self._envia("{}", "application/json")
        n = int(self.headers.get("Content-Length") or 0)
        try:
            p = json.loads(self.rfile.read(n) or "{}")
        except ValueError:
            p = {}
        ok, saida = roda(str(p.get("acao", "")), str(p.get("arg", "")))
        self._envia(json.dumps({"ok": ok, "saida": saida}), "application/json")

    def log_message(self, *a):
        pass


if __name__ == "__main__":
    http.server.ThreadingHTTPServer.allow_reuse_address = True
    http.server.ThreadingHTTPServer(("", 8088), H).serve_forever()
