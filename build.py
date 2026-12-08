"""
Gera o site de treinamento da recepção da Pousada Jovimar.

    python build.py

1. Cria um banco SQLite (site/treinamento.db) a partir de database/schema.sql
   e database/dados.sql.
2. Lê o banco e gera as páginas HTML estáticas na pasta site/,
   prontas para o GitHub Pages.

Só usa a biblioteca padrão do Python (nada para instalar).
"""

import html
import json
import re
import shutil
import sqlite3
from pathlib import Path
from string import Template

RAIZ = Path(__file__).parent
SAIDA = RAIZ / "site"
STATIC = RAIZ / "static"


# ----------------------------------------------------------------- banco
def criar_banco() -> sqlite3.Connection:
    db_path = SAIDA / "treinamento.db"
    if db_path.exists():
        db_path.unlink()
    con = sqlite3.connect(db_path)
    con.row_factory = sqlite3.Row
    con.executescript((RAIZ / "database" / "schema.sql").read_text(encoding="utf-8"))
    con.executescript((RAIZ / "database" / "dados.sql").read_text(encoding="utf-8"))
    con.commit()
    return con


# ----------------------------------------------------------------- utilidades
e = html.escape
BASE = Template((RAIZ / "templates" / "base.html").read_text(encoding="utf-8"))


def logo_html() -> str:
    for nome in ("logo.png", "logo.svg", "logo.jpg", "logo.webp"):
        if (STATIC / "img" / nome).exists():
            return f'<img src="static/img/{nome}" alt="Pousada Jovimar" class="logo-img">'
    return ('<span class="logo-texto"><small>Pousada</small>Jovimar</span>')


def pagina(arquivo: str, titulo: str, conteudo: str, ativo: str, info: dict, corpo_classe: str = "") -> None:
    nav_itens = [
        ("index.html", "Início"),
        ("mensagens.html", "Mensagens"),
        ("avaliacao.html", "Avaliação final"),
    ]
    nav = "".join(
        f'<a href="{href}"{" class=ativo" if href == ativo else ""}>{rotulo}</a>'
        for href, rotulo in nav_itens
    )
    final = BASE.substitute(
        titulo=e(titulo),
        logo=logo_html(),
        nav=nav,
        conteudo=conteudo,
        corpo_classe=corpo_classe,
        nome_pousada=e(info["nome"]),
        cidade=e(info["cidade"]),
        drive=e(info["drive_pasta"]),
        telefone=e(info["telefone"]),
        telefone_link=e(info["telefone_link"]),
        instagram=e(info["instagram"]),
        whatsapp=e(info["whatsapp"]),
        whatsapp_link=e(info["whatsapp_link"]),
        mapa=e(info["mapa"]),
    )
    (SAIDA / arquivo).write_text(final, encoding="utf-8")


def pocoto(fala: str, pose: str = "chapeu", classe: str = "") -> str:
    """pose: chapeu | acenando | pensando  (arquivos static/img/pocoto-<pose>.png)"""
    return f"""
<div class="pocoto {classe}">
  <img src="static/img/pocoto-{pose}.png" alt="Pocotó, o mascote da Jovimar" class="pocoto-img">
  <div class="balao">{fala}</div>
</div>"""


def duracao_txt(seg) -> str:
    return f"{seg // 60}min{seg % 60:02d}s" if seg and seg >= 60 else (f"{seg}s" if seg else "")


def midia_html(m: sqlite3.Row, drive_pasta: str, num: int = 0) -> str:
    icone = "VÍDEO" if m["tipo"] == "video" else "DOC"
    desc = f'<p>{e(m["descricao"])}</p>' if m["descricao"] else ""
    if m["arquivo"] and m["tipo"] == "video":
        arq = e(m["arquivo"])
        nome = Path(m["arquivo"]).stem
        capa = f"static/videos/capas/{nome}.jpg"
        poster = f' poster="{capa}"' if (STATIC / "videos" / "capas" / f"{nome}.jpg").exists() else ""
        rotulo = f'<span class="video-num">{num}</span>' if num else ""
        dur = f'<span class="video-dur">{duracao_txt(m["duracao"])}</span>' if m["duracao"] else ""
        return f"""
<div class="midia midia-video" data-video="{e(nome)}">
  <div class="midia-cab">{rotulo}<div><h4>{e(m['titulo'])}</h4>{desc}</div>{dur}<span class="visto">✓ Assistido</span></div>
  <video controls preload="none" playsinline{poster}><source src="static/{arq}" type="video/mp4"></video>
</div>"""
    if m["arquivo"]:
        return f"""
<div class="midia midia-vazia">
  <div class="midia-icone">{icone}</div>
  <div>
    <h4>{e(m['titulo'])}</h4>{desc}
    <a class="btn" href="static/{e(m['arquivo'])}" download>Baixar documento</a>
  </div>
</div>"""
    if m["drive_id"]:
        did = e(m["drive_id"])
        extra = ""
        if m["tipo"] == "documento":
            extra = (f'<a class="btn btn-sec" target="_blank" rel="noopener" '
                     f'href="https://drive.google.com/file/d/{did}/view">Abrir em tela cheia</a>')
        return f"""
<div class="midia midia-{m['tipo']}">
  <h4>{e(m['titulo'])}</h4>{desc}
  <div class="embed"><iframe src="https://drive.google.com/file/d/{did}/preview"
       allow="autoplay; fullscreen" allowfullscreen loading="lazy"></iframe></div>
  {extra}
</div>"""
    return f"""
<div class="midia midia-vazia">
  <div class="midia-icone">{icone}</div>
  <div>
    <h4>{e(m['titulo'])}</h4>{desc}
    <p class="aviso">Em breve aqui. Enquanto isso, acesse a pasta de materiais.</p>
    <a class="btn btn-sec" target="_blank" rel="noopener" href="{e(drive_pasta)}">Abrir pasta no Drive</a>
  </div>
</div>"""


def pergunta_json(p: sqlite3.Row) -> dict:
    return {
        "pergunta": p["pergunta"],
        "opcoes": {k: p[f"opcao_{k}"] for k in "abcd"},
        "correta": p["correta"],
        "explicacao": p["explicacao"],
    }


def whatsapp_para_html(texto: str) -> str:
    """Mostra *negrito* e [campos] como no WhatsApp (apenas para visualização)."""
    t = e(texto)
    t = re.sub(r"\*(.+?)\*", r"<strong>\1</strong>", t)
    t = re.sub(r"\[(.+?)\]", r'<mark class="campo">[\1]</mark>', t)
    for v in ("nome", "atendente", "saudacao", "despedida"):
        t = t.replace("{" + v + "}", f'<span class="var" data-var="{v}">{{{v}}}</span>')
    return t


# ----------------------------------------------------------------- páginas
def gerar_index(con, info, etapas):
    cards = []
    for et in etapas:
        cards.append(f"""
<a class="etapa-card" href="etapa-{et['slug']}.html" data-etapa="{et['id']}" data-ordem="{et['ordem']}">
  <div class="etapa-num">Etapa {et['ordem']}</div>
  <h3>{e(et['titulo'])}</h3>
  <p>{e(et['resumo'])}</p>
  <span class="etapa-status"></span>
</a>""")
    cards.append("""
<a class="etapa-card etapa-final" href="avaliacao.html" data-etapa="final">
  <div class="etapa-num">Final</div>
  <h3>Avaliação final</h3>
  <p>10 questões gerais para fechar o treinamento com chave de ouro.</p>
  <span class="etapa-status"></span>
</a>""")

    fotos = []
    for f in con.execute("SELECT * FROM fotos ORDER BY ordem"):
        if (STATIC / "fotos" / f["arquivo"]).exists():
            fotos.append(f'<figure class="foto"><img src="static/fotos/{e(f["arquivo"])}" '
                         f'alt="{e(f["legenda"])}" loading="lazy"><figcaption>{e(f["legenda"])}</figcaption></figure>')
        else:
            fotos.append(f'<figure class="foto foto-vazia">'
                         f'<figcaption>{e(f["legenda"])}</figcaption></figure>')

    conteudo = f"""
<section class="hero">
  <div class="hero-texto">
    <p class="sobretitulo">Treinamento da Recepção</p>
    <h1>Bem-vindo(a) à equipe <span>{e(info['nome'])}</span>!</h1>
    <p>Aqui você vai aprender, etapa por etapa, tudo o que precisa para receber nossos hóspedes do jeitinho Jovimar.</p>
    <p class="saudacao" id="saudacao" hidden></p>
  </div>
  <div class="hero-pocoto">
    <img src="static/img/pocoto-acenando.png" alt="Pocotó, o mascote da Pousada Jovimar">
    <div class="balao" id="balao-inicio">Ôôô! Eu sou o <strong>Pocotó</strong> e vou te acompanhar em todo o treinamento!</div>
  </div>
</section>

<section class="progresso-box">
  <div class="progresso-topo"><strong>Seu progresso</strong><span id="progresso-texto">0 de {len(etapas)} etapas</span></div>
  <div class="barra"><div class="barra-fill" id="barra-fill"></div><img src="static/img/pocoto-acenando.png" class="barra-pocoto" id="barra-pocoto" alt=""></div>
</section>

<section>
  <h2 class="secao-titulo">Etapas do treinamento</h2>
  <div class="etapas-grid" id="etapas-grid" data-total="{len(etapas)}">{''.join(cards)}</div>
</section>

<section>
  <h2 class="secao-titulo">Conheça a nossa casa</h2>
  <div class="galeria">{''.join(fotos)}</div>
  <div class="contato">
    <a class="btn" href="{e(info['whatsapp_link'])}" target="_blank" rel="noopener">WhatsApp {e(info['whatsapp'])}</a>
    <a class="btn btn-sec" href="{e(info['instagram'])}" target="_blank" rel="noopener">Instagram da pousada</a>
    <a class="btn btn-sec" href="{e(info['telefone_link'])}">Telefone {e(info['telefone'])}</a>
    <a class="btn btn-sec" href="{e(info['mapa'])}" target="_blank" rel="noopener">Ver no mapa</a>
  </div>
</section>

<p class="centro pequeno"><button class="link" id="reiniciar">↺ Reiniciar meu progresso</button></p>
"""
    pagina("index.html", f"Treinamento Recepção – {info['nome']}", conteudo, "index.html", info, "pg-inicio")


def gerar_etapas(con, info, etapas):
    total = len(etapas)
    for i, et in enumerate(etapas):
        midias = con.execute("SELECT * FROM midias WHERE etapa_id=? ORDER BY ordem", (et["id"],)).fetchall()
        bloco_midias = ""
        if midias:
            videos = [m for m in midias if m["tipo"] == "video"]
            titulo = "Vídeo-aulas" if len(videos) > 1 else ("Vídeo" if videos else "Materiais")
            contador = (f'<p class="videos-contador" data-total="{len(videos)}"><span>0</span> de {len(videos)} vídeos assistidos</p>'
                        if len(videos) > 1 else "")
            n = 0
            itens = []
            for m in midias:
                if m["tipo"] == "video":
                    n += 1
                itens.append(midia_html(m, info["drive_pasta"], n if m["tipo"] == "video" and len(videos) > 1 else 0))
            bloco_midias = (f'<h3 class="secao-titulo">{titulo}</h3>{contador}<div class="midias">'
                            + "".join(itens) + "</div>")

        perg = con.execute("SELECT * FROM perguntas WHERE etapa_id=? ORDER BY ordem LIMIT 1", (et["id"],)).fetchone()
        checagem = ""
        if perg:
            checagem = f"""
<section class="checagem" id="checagem">
  <div class="checagem-topo"><img src="static/img/pocoto-pensando.png" alt=""><h3>Checagem do Pocotó</h3></div>
  <p>Responda certinho para concluir a etapa:</p>
  <div class="quiz-q" data-pergunta='{e(json.dumps(pergunta_json(perg), ensure_ascii=False))}'></div>
</section>"""

        proxima = (f'etapa-{etapas[i + 1]["slug"]}.html', f'Próxima: {etapas[i + 1]["titulo"]} →') \
            if i + 1 < total else ("avaliacao.html", "Ir para a avaliação final")
        anterior = f'<a class="btn btn-sec" href="etapa-{etapas[i - 1]["slug"]}.html">← Anterior</a>' if i else \
            '<a class="btn btn-sec" href="index.html">← Início</a>'

        conteudo = f"""
<div class="etapa-pagina" data-etapa="{et['id']}" data-ordem="{et['ordem']}" data-total="{total}">
  <div class="trilha">{''.join(f'<span class="ponto" data-etapa="{x["id"]}" title="{e(x["titulo"])}">{x["ordem"]}</span>' for x in etapas)}</div>
  <p class="sobretitulo">Etapa {et['ordem']} de {total}</p>
  <h1>{e(et['titulo'])}</h1>
  {pocoto(e(et['fala_pocoto']))}
  <div class="aviso-bloqueio" id="aviso-bloqueio" hidden>
    Você ainda não concluiu a etapa anterior. Pode dar uma olhada, mas o ideal é seguir a ordem.
  </div>
  <article class="conteudo">{et['conteudo_html']}</article>
  {bloco_midias}
  {checagem}
  <div class="concluir-box">
    <button class="btn btn-grande" id="btn-concluir" {'disabled' if perg else ''}>Concluir etapa</button>
    <p class="pequeno" id="concluir-dica">{'Responda a checagem acima para liberar.' if perg else ''}</p>
  </div>
  <nav class="nav-etapas">{anterior}<a class="btn" id="btn-proxima" href="{proxima[0]}">{e(proxima[1])}</a></nav>
</div>"""
        pagina(f"etapa-{et['slug']}.html", f"{et['titulo']} – Treinamento Jovimar", conteudo, "", info, "pg-etapa")


def gerar_mensagens(con, info):
    cats, cards = [], []
    for m in con.execute("SELECT * FROM mensagens ORDER BY ordem"):
        if m["categoria"] not in cats:
            cats.append(m["categoria"])
        cards.append(f"""
<div class="msg-card{' msg-principal' if m['principal'] else ''}" data-cat="{e(m['categoria'])}" data-busca="{e((m['titulo'] + ' ' + m['quando'] + ' ' + m['texto']).lower())}">
  <div class="msg-topo">
    <div><h3>{e(m['titulo'])}</h3><small>{e(m['quando'])}</small></div>
    <span class="msg-cat">{e(m['categoria'])}</span>
  </div>
  <div class="msg-preview">{whatsapp_para_html(m['texto'])}</div>
  <textarea class="msg-raw" hidden>{e(m['texto'])}</textarea>
  <button class="btn btn-copiar">Copiar mensagem</button>
</div>""")
    filtros = '<button class="filtro ativo" data-cat="">Todas</button>' + "".join(
        f'<button class="filtro" data-cat="{e(c)}">{e(c)}</button>' for c in cats)
    conteudo = f"""
<p class="sobretitulo">Copia e cola</p>
<h1>Mensagens prontas</h1>
<p class="lead">Mensagens oficiais para o atendimento ao cliente pelo WhatsApp. Os emojis e o <strong>negrito</strong> já estão prontos – é só copiar e colar.</p>
{pocoto(pose='acenando', fala='Preenche os nomes aqui embaixo que eu coloco nas mensagens pra você! O bom dia, boa tarde ou boa noite eu ajusto sozinho pelo horário. Depois é só trocar o que estiver em <mark class="campo">[colchetes]</mark> e copiar.')}
<div class="msg-campos">
  <label>Nome do hóspede <input type="text" id="var-nome" placeholder="ex.: Maria"></label>
  <label>Seu nome <input type="text" id="var-atendente" placeholder="ex.: Ana"></label>
  <label>Saudação <select id="var-saudacao">
    <option value="">Automática</option>
    <option value="Bom dia">Bom dia</option>
    <option value="Boa tarde">Boa tarde</option>
    <option value="Boa noite">Boa noite</option>
  </select></label>
</div>
<div class="msg-busca"><input type="search" id="busca-msg" placeholder="Buscar mensagem (ex.: pet, estorno, café, desconto...)"><span id="msg-total"></span></div>
<div class="filtros">{filtros}</div>
<div class="msgs-grid">{''.join(cards)}</div>
<p class="centro pequeno" id="msg-nada" hidden>Nenhuma mensagem encontrada.</p>
<div class="toast" id="toast">Mensagem copiada! Agora é só colar no WhatsApp.</div>
"""
    pagina("mensagens.html", f"Mensagens prontas – {info['nome']}", conteudo, "mensagens.html", info, "pg-mensagens")


def gerar_avaliacao(con, info, etapas):
    perguntas = [pergunta_json(p) for p in con.execute("SELECT * FROM perguntas WHERE etapa_id IS NULL ORDER BY ordem")]
    conteudo = f"""
<div class="avaliacao" data-total-etapas="{len(etapas)}">
  <p class="sobretitulo">Etapa final</p>
  <h1>Avaliação final</h1>
  <div id="av-bloqueada" hidden>
    {pocoto(pose='pensando', fala='Calma, apressadinho(a)! Termine todas as etapas primeiro e depois volta aqui pra prova final!')}
    <p class="centro"><a class="btn" href="index.html">Ver minhas etapas</a></p>
  </div>
  <div id="av-intro" hidden>
    {pocoto(pose='acenando', fala='Chegou a hora! São <strong>10 questões</strong> sobre tudo o que você aprendeu. Acertando <strong>7 ou mais</strong>, você está aprovado(a). Boa sorte!')}
    <p class="centro"><button class="btn btn-grande" id="av-comecar">Começar avaliação</button></p>
  </div>
  <div id="av-quiz" hidden>
    <div class="av-topo"><span id="av-contador"></span><div class="barra pequena"><div class="barra-fill" id="av-barra"></div></div></div>
    <div class="quiz-q" id="av-pergunta"></div>
    <p class="centro"><button class="btn" id="av-proxima" hidden>Próxima →</button></p>
  </div>
  <div id="av-resultado" hidden></div>
</div>
<script id="quiz-data" type="application/json">{json.dumps(perguntas, ensure_ascii=False).replace('</', '<\\/')}</script>
<canvas id="confete"></canvas>
"""
    pagina("avaliacao.html", f"Avaliação final – {info['nome']}", conteudo, "avaliacao.html", info, "pg-avaliacao")


# ----------------------------------------------------------------- main
def main():
    if SAIDA.exists():
        shutil.rmtree(SAIDA)
    SAIDA.mkdir()
    shutil.copytree(STATIC, SAIDA / "static")
    (SAIDA / ".nojekyll").write_text("")
    shutil.copy(RAIZ / "LEIA-ME-offline.txt", SAIDA / "LEIA-ME.txt")  # instruções da versão offline

    con = criar_banco()
    info = {r["chave"]: r["valor"] for r in con.execute("SELECT * FROM info")}
    etapas = con.execute("SELECT * FROM etapas ORDER BY ordem").fetchall()

    gerar_index(con, info, etapas)
    gerar_etapas(con, info, etapas)
    gerar_mensagens(con, info)
    gerar_avaliacao(con, info, etapas)
    con.close()

    print(f"✅ Site gerado em {SAIDA}  ({len(list(SAIDA.glob('*.html')))} páginas)")


if __name__ == "__main__":
    main()
