/* =========================================================
   Treinamento Recepção – Pousada Jovimar
   Progresso salvo no navegador (localStorage), separado por usuário
   ========================================================= */
(function () {
  "use strict";

  const U = window.JOVIMAR_USUARIO;   // definido por login.js
  if (!U) return;                      // sem login: a tela de login está aberta
  const CHAVE = "jovimar_treinamento_v1_" + U.usuario;
  const $ = (s, el = document) => el.querySelector(s);
  const $$ = (s, el = document) => Array.from(el.querySelectorAll(s));

  const estado = carregar();
  estado.nome = U.nome;
  function carregar() {
    try { return Object.assign({ nome: "", feitas: [], nota: null }, JSON.parse(localStorage.getItem(CHAVE))); }
    catch (_) { return { nome: "", feitas: [], nota: null }; }
  }
  function salvar() { localStorage.setItem(CHAVE, JSON.stringify(estado)); }
  const feita = (id) => estado.feitas.includes(Number(id));
  const primeiroNome = () => (estado.nome || "").trim().split(/\s+/)[0] || "";

  /* ---------------- pergunta de múltipla escolha ---------------- */
  function montarPergunta(container, p, aoResponder, opts = {}) {
    container.innerHTML = "";
    const h = document.createElement("h3");
    h.textContent = p.pergunta;
    container.appendChild(h);
    const lista = document.createElement("div");
    lista.className = "opcoes";
    Object.entries(p.opcoes).forEach(([letra, texto]) => {
      const b = document.createElement("button");
      b.type = "button";
      b.className = "opcao";
      b.innerHTML = `<span class="letra">${letra.toUpperCase()}</span>`;
      b.appendChild(document.createTextNode(texto));
      b.addEventListener("click", () => {
        const acertou = letra === p.correta;
        const fb = container.querySelector(".feedback") || document.createElement("div");
        if (acertou || opts.umaTentativa) {
          $$(".opcao", lista).forEach((x) => (x.disabled = true));
          lista.children[["a", "b", "c", "d"].indexOf(p.correta)].classList.add("certa");
        }
        if (!acertou) b.classList.add("errada");
        if (!acertou && !opts.umaTentativa) b.disabled = true;
        fb.className = "feedback " + (acertou ? "bom" : "ruim");
        fb.textContent = acertou
          ? "Isso aí! " + p.explicacao
          : opts.umaTentativa ? "Não foi dessa vez. " + p.explicacao : "Quase! Tenta de novo.";
        container.appendChild(fb);
        aoResponder(acertou);
      });
      lista.appendChild(b);
    });
    container.appendChild(lista);
  }

  /* ---------------- página inicial ---------------- */
  function paginaInicial() {
    const grid = $("#etapas-grid");
    if (!grid) return;
    const total = Number(grid.dataset.total);
    const saud = $("#saudacao");
    const balao = $("#balao-inicio");

    function atualizarNome() {
      if (estado.nome) {
        saud.hidden = false;
        const n = primeiroNome();
        saud.textContent = `Que bom te ver, ${n}!`;
        const qtd = estado.feitas.length;
        balao.innerHTML = qtd === 0
          ? `Bora começar, <strong>${esc(n)}</strong>? Clica na <strong>Etapa 1</strong>!`
          : qtd < total
            ? `Mandou bem, <strong>${esc(n)}</strong>! Já são ${qtd} etapa(s). Continua que tá ficando bonito!`
            : `Uhuul, <strong>${esc(n)}</strong>! Todas as etapas feitas. Agora é a <strong>avaliação final</strong>!`;
      }
    }
    atualizarNome();

    let proxima = null;
    $$(".etapa-card", grid).forEach((card) => {
      const st = $(".etapa-status", card);
      if (card.dataset.etapa === "final") {
        const liberado = estado.feitas.length >= total;
        card.classList.toggle("bloqueada", !liberado);
        card.classList.toggle("atual", liberado && estado.nota === null);
        st.textContent = estado.nota !== null ? `Nota ${estado.nota}/10` : liberado ? "Liberada!" : "Bloqueada";
        return;
      }
      if (feita(card.dataset.etapa)) { card.classList.add("feita"); st.textContent = "✓ Concluída"; }
      else if (!proxima) { proxima = card; card.classList.add("atual"); st.textContent = "Você está aqui"; }
      else { card.classList.add("bloqueada"); st.textContent = "Bloqueada"; }
    });

    const pct = Math.round((estado.feitas.length / total) * 100);
    $("#progresso-texto").textContent = `${estado.feitas.length} de ${total} etapas · ${pct}%`;
    requestAnimationFrame(() => {
      $("#barra-fill").style.width = pct + "%";
      $("#barra-pocoto").style.left = pct + "%";
    });

    $("#reiniciar").addEventListener("click", () => {
      if (confirm("Apagar seu progresso e recomeçar o treinamento?")) {
        localStorage.removeItem(CHAVE); localStorage.removeItem(CHAVE + "_videos"); location.reload();
      }
    });
  }

  /* ---------------- páginas de etapa ---------------- */
  function paginaEtapa() {
    const pg = $(".etapa-pagina");
    if (!pg) return;
    const id = Number(pg.dataset.etapa);
    const btn = $("#btn-concluir");
    const dica = $("#concluir-dica");

    function marcarTrilha() {
      $$(".ponto").forEach((p) => {
        p.classList.toggle("feita", feita(p.dataset.etapa));
        p.classList.toggle("aqui", Number(p.dataset.etapa) === id);
      });
    }
    marcarTrilha();

    // etapa anterior pendente?
    const anteriores = $$(".ponto").map((p) => Number(p.dataset.etapa)).filter((x) => x < id);
    if (anteriores.some((x) => !feita(x))) $("#aviso-bloqueio").hidden = false;

    function jaConcluida() {
      btn.disabled = true;
      btn.textContent = "Etapa concluída!";
      dica.textContent = "Siga para a próxima etapa.";
      $("#btn-proxima").classList.add("btn-grande");
    }

    const q = $(".quiz-q", pg);
    if (q) {
      const p = JSON.parse(q.dataset.pergunta);
      montarPergunta(q, p, (ok) => {
        if (ok && !feita(id)) { btn.disabled = false; dica.textContent = "Agora sim! Clique para concluir."; }
      });
    }
    if (feita(id)) jaConcluida();

    btn.addEventListener("click", () => {
      if (!feita(id)) estado.feitas.push(id);
      salvar(); marcarTrilha(); jaConcluida();
      const balao = $(".pocoto .balao");
      const n = primeiroNome();
      balao.innerHTML = `Etapa concluída${n ? ", <strong>" + esc(n) + "</strong>" : ""}! Bora pra próxima?`;
      $(".pocoto-img").style.animation = "pulo .6s ease-in-out 3";
      confete(1200);
    });

    // Vídeos assistidos (conta quando chega a 90% do vídeo)
    const vistos = new Set(JSON.parse(localStorage.getItem(CHAVE + "_videos") || "[]"));
    const cont = $(".videos-contador span");
    function marcarVideos() {
      let n = 0;
      $$(".midia-video").forEach((m) => {
        const ok = vistos.has(m.dataset.video);
        m.classList.toggle("assistido", ok);
        if (ok) n++;
      });
      if (cont) cont.textContent = n;
    }
    $$(".midia-video").forEach((m) => {
      const v = $("video", m);
      v.addEventListener("play", () => $$("video").forEach((o) => o !== v && o.pause()));
      v.addEventListener("timeupdate", () => {
        if (v.duration && v.currentTime / v.duration > 0.9 && !vistos.has(m.dataset.video)) {
          vistos.add(m.dataset.video);
          localStorage.setItem(CHAVE + "_videos", JSON.stringify([...vistos]));
          marcarVideos();
        }
      });
    });
    marcarVideos();

    // Uniforme do dia (etapa de apresentação pessoal)
    const uh = $("#uniforme-hoje");
    if (uh) {
      const dias = ["domingo", "segunda-feira", "terça-feira", "quarta-feira", "quinta-feira", "sexta-feira", "sábado"];
      const d = new Date().getDay();
      const novo = d === 0 || d >= 4;
      uh.innerHTML = `<div class="card-hoje">
        <div class="camisa ${novo ? "novo" : "antigo"}"></div>
        <div><small>Hoje é <strong>${dias[d]}</strong>, então o uniforme do dia é:</small><br>
        <strong style="font-size:1.25rem">${novo ? "Uniforme novo (verde-claro)" : "Uniforme antigo"}</strong><br>
        <small>Lembrete: em <strong>feriados</strong> usamos sempre o uniforme novo.</small></div></div>`;
    }
  }

  /* ---------------- mensagens ---------------- */
  function paginaMensagens() {
    if (!$(".msgs-grid")) return;
    const inNome = $("#var-nome");
    const inAt = $("#var-atendente");
    const inSaud = $("#var-saudacao");
    inAt.value = localStorage.getItem(CHAVE + "_atendente") || primeiroNome();

    // Bom dia (5h–11h59), Boa tarde (12h–17h59), Boa noite (18h–4h59)
    const saudacaoAgora = () => { const h = new Date().getHours(); return h >= 5 && h < 12 ? "Bom dia" : h >= 12 && h < 18 ? "Boa tarde" : "Boa noite"; };
    const DESPEDIDA = { "Bom dia": "um ótimo dia", "Boa tarde": "uma ótima tarde", "Boa noite": "uma ótima noite" };

    function valores() {
      const saud = inSaud.value || saudacaoAgora();
      return { nome: inNome.value.trim(), atendente: inAt.value.trim(), saudacao: saud, despedida: DESPEDIDA[saud] };
    }
    function aplicar() {
      const vals = valores();
      localStorage.setItem(CHAVE + "_atendente", vals.atendente);
      $$(".var").forEach((s) => {
        const v = vals[s.dataset.var];
        s.textContent = v || "{" + s.dataset.var + "}";
        s.classList.toggle("preenchida", !!v);
      });
      inSaud.options[0].textContent = "Automática (" + saudacaoAgora().toLowerCase() + ")";
    }
    [inNome, inAt].forEach((i) => i.addEventListener("input", aplicar));
    inSaud.addEventListener("change", aplicar);
    setInterval(aplicar, 60000); // virou o horário com a página aberta
    aplicar();

    $$(".btn-copiar").forEach((b) => b.addEventListener("click", async () => {
      const card = b.closest(".msg-card");
      const vals = valores();
      let texto = $(".msg-raw", card).value;
      texto = texto.split("{nome}").join(vals.nome || "[nome do hóspede]");
      texto = texto.split("{atendente}").join(vals.atendente || "[seu nome]");
      texto = texto.split("{saudacao}").join(vals.saudacao);
      texto = texto.split("{despedida}").join(vals.despedida);
      try { await navigator.clipboard.writeText(texto); }
      catch (_) {
        const t = document.createElement("textarea");
        t.value = texto; document.body.appendChild(t); t.select(); document.execCommand("copy"); t.remove();
      }
      b.textContent = "Copiado!"; b.classList.add("copiado");
      const toast = $("#toast"); toast.classList.add("show");
      setTimeout(() => { b.textContent = "Copiar mensagem"; b.classList.remove("copiado"); toast.classList.remove("show"); }, 2000);
    }));

    // mensagens longas: mostrar o início e um botão "ver completa"
    // (antes de filtrar: cartões escondidos não têm altura)
    $$(".msg-preview").forEach((pv) => {
      if (pv.scrollHeight > 300) {
        pv.classList.add("recolhida");
        const b = document.createElement("button");
        b.type = "button"; b.className = "link ver-mais"; b.textContent = "Ver mensagem completa";
        b.addEventListener("click", () => {
          const rec = pv.classList.toggle("recolhida");
          b.textContent = rec ? "Ver mensagem completa" : "Recolher";
        });
        pv.after(b);
      }
    });

    let cat = "";
    const busca = $("#busca-msg");
    const semAcento = (s) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
    function filtrar() {
      const termo = semAcento(busca.value.trim());
      let n = 0;
      $$(".msg-card").forEach((c) => {
        const ok = (!cat || c.dataset.cat === cat) && (!termo || semAcento(c.dataset.busca).includes(termo));
        c.hidden = !ok;
        if (ok) n++;
      });
      $("#msg-total").textContent = n + (n === 1 ? " mensagem" : " mensagens");
      $("#msg-nada").hidden = n > 0;
    }
    $$(".filtro").forEach((f) => {
      const n = f.dataset.cat ? $$(`.msg-card[data-cat="${f.dataset.cat}"]`).length : $$(".msg-card").length;
      f.insertAdjacentHTML("beforeend", ` <span class="filtro-n">${n}</span>`);
    });
    $$(".filtro").forEach((f) => f.addEventListener("click", () => {
      cat = f.dataset.cat;
      $$(".filtro").forEach((x) => x.classList.toggle("ativo", x === f));
      filtrar();
    }));
    busca.addEventListener("input", filtrar);
    filtrar();
  }

  /* ---------------- avaliação final ---------------- */
  function paginaAvaliacao() {
    const av = $(".avaliacao");
    if (!av) return;
    const total = Number(av.dataset.totalEtapas);
    const perguntas = JSON.parse($("#quiz-data").textContent);
    if (estado.feitas.length < total) { $("#av-bloqueada").hidden = false; return; }
    $("#av-intro").hidden = false;

    let i = 0, acertos = 0;
    $("#av-comecar").addEventListener("click", () => {
      $("#av-intro").hidden = true; $("#av-quiz").hidden = false; mostrar();
    });
    function mostrar() {
      $("#av-contador").textContent = `Questão ${i + 1} de ${perguntas.length}`;
      $("#av-barra").style.width = (i / perguntas.length) * 100 + "%";
      $("#av-proxima").hidden = true;
      montarPergunta($("#av-pergunta"), perguntas[i], (ok) => {
        if (ok) acertos++;
        $("#av-proxima").hidden = false;
        $("#av-proxima").textContent = i + 1 < perguntas.length ? "Próxima →" : "Ver resultado";
      }, { umaTentativa: true });
    }
    $("#av-proxima").addEventListener("click", () => {
      i++;
      if (i < perguntas.length) return mostrar();
      resultado();
    });

    function resultado() {
      $("#av-quiz").hidden = true;
      estado.nota = Math.max(acertos, estado.nota || 0); salvar();
      const nome = estado.nome || "colaborador(a)";
      const aprovado = acertos >= 7;
      const hoje = new Date().toLocaleDateString("pt-BR");
      const r = $("#av-resultado");
      r.hidden = false;
      r.innerHTML = aprovado ? `
        <div class="resultado">
          <img src="static/img/pocoto-acenando.png" alt="Pocotó comemorando">
          <div class="nota">${acertos}/10</div>
          <h2>Parabéns, ${esc(primeiroNome() || nome)}!</h2>
          <p>Você concluiu o treinamento da recepção. O Pocotó e toda a equipe agradecem a sua dedicação.</p>
          <div class="certificado">
            <h2>Seja bem-vindo(a)!</h2>
            <p>A <strong>Pousada Jovimar</strong> certifica que</p>
            <p class="nome-cert">${esc(nome)}</p>
            <p>concluiu o <strong>Treinamento da Recepção</strong> com <strong>${acertos} de 10</strong> acertos.</p>
            <p>Obrigado por fazer parte da nossa família! Que cada hóspede sinta, no seu atendimento, o carinho de estar em casa.</p>
            <p class="pequeno">${hoje}</p>
          </div>
          <p style="margin-top:22px"><button class="btn" onclick="window.print()">Imprimir certificado</button>
          <a class="btn btn-sec" href="index.html">Voltar ao início</a></p>
        </div>` : `
        <div class="resultado">
          <img src="static/img/pocoto-pensando.png" alt="Pocotó">
          <div class="nota">${acertos}/10</div>
          <h2>Quase lá, ${esc(primeiroNome() || nome)}!</h2>
          <p>Você precisa de <strong>7 acertos</strong> para concluir. Revise as etapas e tente de novo – o Pocotó confia em você!</p>
          <p><button class="btn" onclick="location.reload()">Tentar novamente</button>
          <a class="btn btn-sec" href="index.html">Revisar etapas</a></p>
        </div>`;
      if (aprovado) confete(5000);
      window.scrollTo({ top: 0, behavior: "smooth" });
    }
  }

  /* ---------------- confete ---------------- */
  function confete(duracao) {
    let c = $("#confete");
    if (!c) { c = document.createElement("canvas"); c.id = "confete"; document.body.appendChild(c); }
    const ctx = c.getContext("2d");
    c.width = innerWidth; c.height = innerHeight;
    const cores = ["#1f7a3a", "#8cc63f", "#f2c14e", "#2e9a50", "#ffffff", "#8a5a2b"];
    const ps = Array.from({ length: 160 }, () => ({
      x: Math.random() * c.width, y: -20 - Math.random() * c.height * .5,
      r: 4 + Math.random() * 6, vy: 2 + Math.random() * 3, vx: -1.5 + Math.random() * 3,
      a: Math.random() * 6, va: -.2 + Math.random() * .4, cor: cores[Math.floor(Math.random() * cores.length)],
    }));
    const fim = performance.now() + duracao;
    (function quadro(t) {
      ctx.clearRect(0, 0, c.width, c.height);
      ps.forEach((p) => {
        p.x += p.vx; p.y += p.vy; p.a += p.va;
        if (p.y > c.height && t < fim) { p.y = -10; p.x = Math.random() * c.width; }
        ctx.save(); ctx.translate(p.x, p.y); ctx.rotate(p.a);
        ctx.fillStyle = p.cor; ctx.fillRect(-p.r / 2, -p.r / 4, p.r, p.r / 2); ctx.restore();
      });
      if (t < fim + 3000) requestAnimationFrame(quadro); else ctx.clearRect(0, 0, c.width, c.height);
    })(performance.now());
  }

  function esc(s) { return String(s).replace(/[&<>"']/g, (m) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[m])); }

  paginaInicial();
  paginaEtapa();
  paginaMensagens();
  paginaAvaliacao();
})();
