#!/usr/bin/env python3
"""python3 web/test_labweb.py — checa o conversor de texto e a lista de comandos."""
from labweb import fmt, roda

assert fmt("um\ndois\n\ntres") == "<p>um dois</p><p>tres</p>"
assert fmt("`a<b` e **c**") == "<p><code>a&lt;b</code> e <b>c</b></p>"
assert fmt("- a\n  continua\n- b\n\nfim") == "<ul><li>a continua</li><li>b</li></ul><p>fim</p>"
assert fmt("1. a\n2. b\n- c") == "<ol><li>a</li><li>b</li></ol><ul><li>c</li></ul>"
assert fmt("- a\n\n    ls -l\n    pwd") == (
    '<ul><li>a</li></ul><div class="cmd"><pre>ls -l\npwd</pre>'
    "<button data-copiar>Copiar</button></div>")
assert fmt("") == ""
for acao, arg in [("rm", ""), ("iniciar", "3;id"), ("iniciar", "-1"), ("iniciar", "٣"), ("passo", "1\n")]:
    assert roda(acao, arg) == (False, "erro: comando não permitido"), (acao, arg)
print("ok")
