/* =========================================================
   Login simples – Treinamento Recepção Pousada Jovimar
   Os cadastros ficam salvos neste navegador (localStorage).
   Cada usuário tem o seu próprio progresso.
   ========================================================= */
(function () {
  "use strict";

  const USUARIOS = "jovimar_usuarios_v1";
  const SESSAO = "jovimar_sessao_v1";

  const lerUsuarios = () => { try { return JSON.parse(localStorage.getItem(USUARIOS)) || {}; } catch (_) { return {}; } };
  const gravarUsuarios = (u) => localStorage.setItem(USUARIOS, JSON.stringify(u));
  const normalizar = (s) => s.trim().toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/\s+/g, ".");

  async function hash(usuario, senha) {
    const texto = "jovimar|" + usuario + "|" + senha;
    if (window.crypto && crypto.subtle) {
      const buf = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(texto));
      return Array.from(new Uint8Array(buf)).map((b) => b.toString(16).padStart(2, "0")).join("");
    }
    let h = 5381; // alternativa simples quando o navegador não oferece crypto.subtle
    for (let i = 0; i < texto.length; i++) h = ((h << 5) + h + texto.charCodeAt(i)) | 0;
    return "s" + (h >>> 0).toString(16);
  }

  // ---- usuário já logado?
  const usuarioAtual = localStorage.getItem(SESSAO);
  const usuarios = lerUsuarios();
  if (usuarioAtual && usuarios[usuarioAtual]) {
    window.JOVIMAR_USUARIO = { usuario: usuarioAtual, nome: usuarios[usuarioAtual].nome };
    document.addEventListener("DOMContentLoaded", montarCabecalho);
    return;
  }
  if (usuarioAtual) localStorage.removeItem(SESSAO);

  // ---- ninguém logado: mostra a tela de login
  document.documentElement.classList.add("sem-login");
  document.addEventListener("DOMContentLoaded", montarLogin);

  function montarCabecalho() {
    const box = document.getElementById("usuario-box");
    if (!box) return;
    const u = window.JOVIMAR_USUARIO;
    box.innerHTML = `<span class="usuario-nome"></span><button type="button" class="usuario-sair">Sair</button>`;
    box.querySelector(".usuario-nome").textContent = u.nome.split(/\s+/)[0];
    box.querySelector(".usuario-sair").addEventListener("click", () => {
      localStorage.removeItem(SESSAO);
      location.href = "index.html";
    });
  }

  function montarLogin() {
    const tela = document.createElement("div");
    tela.className = "login-tela";
    tela.innerHTML = `
      <div class="login-caixa">
        <img src="static/img/logo.png" alt="Pousada Jovimar" class="login-logo">
        <h1>Treinamento da Recepção</h1>
        <div class="login-abas">
          <button type="button" class="ativa" data-aba="entrar">Entrar</button>
          <button type="button" data-aba="cadastro">Criar cadastro</button>
        </div>

        <form class="login-form" data-form="entrar">
          <label>Usuário <input name="usuario" autocomplete="username" required></label>
          <label>Senha <input name="senha" type="password" autocomplete="current-password" inputmode="numeric" required></label>
          <p class="login-erro" hidden></p>
          <button class="btn btn-grande" type="submit">Entrar</button>
          <button type="button" class="link" data-aba="esqueci">Esqueci minha senha</button>
        </form>

        <form class="login-form" data-form="cadastro" hidden>
          <label>Nome completo <input name="nome" autocomplete="name" required></label>
          <label>Usuário <input name="usuario" autocomplete="username" placeholder="ex.: maria.silva" required></label>
          <label>Senha <input name="senha" type="password" autocomplete="new-password" inputmode="numeric" placeholder="ex.: 1234" required></label>
          <p class="login-erro" hidden></p>
          <button class="btn btn-grande" type="submit">Criar cadastro e entrar</button>
        </form>

        <form class="login-form" data-form="esqueci" hidden>
          <p class="pequeno">Informe o usuário e o nome completo que você cadastrou para criar uma nova senha.</p>
          <label>Usuário <input name="usuario" required></label>
          <label>Nome completo <input name="nome" required></label>
          <label>Nova senha <input name="senha" type="password" inputmode="numeric" required></label>
          <p class="login-erro" hidden></p>
          <button class="btn btn-grande" type="submit">Salvar nova senha</button>
          <button type="button" class="link" data-aba="entrar">Voltar</button>
        </form>

        <p class="login-nota">O cadastro e o progresso ficam salvos neste aparelho.</p>
      </div>
      <img src="static/img/pocoto-acenando.png" alt="" class="login-pocoto">`;
    document.body.appendChild(tela);

    const mostrar = (aba) => {
      tela.querySelectorAll(".login-form").forEach((f) => (f.hidden = f.dataset.form !== aba));
      tela.querySelectorAll(".login-abas button").forEach((b) => b.classList.toggle("ativa", b.dataset.aba === aba));
      const f = tela.querySelector(`[data-form="${aba}"] input`);
      if (f) f.focus();
    };
    tela.querySelectorAll("[data-aba]").forEach((b) => b.addEventListener("click", () => mostrar(b.dataset.aba)));
    if (Object.keys(lerUsuarios()).length === 0) mostrar("cadastro"); else mostrar("entrar");

    const erro = (form, msg) => { const p = form.querySelector(".login-erro"); p.textContent = msg; p.hidden = false; };
    const entrar = (usuario) => { localStorage.setItem(SESSAO, usuario); location.reload(); };

    tela.querySelector('[data-form="entrar"]').addEventListener("submit", async (ev) => {
      ev.preventDefault();
      const f = ev.target, u = normalizar(f.usuario.value), todos = lerUsuarios();
      if (!todos[u]) return erro(f, "Usuário não encontrado neste aparelho. Confira ou crie um cadastro.");
      if (todos[u].senha !== (await hash(u, f.senha.value))) return erro(f, "Senha incorreta.");
      entrar(u);
    });

    tela.querySelector('[data-form="cadastro"]').addEventListener("submit", async (ev) => {
      ev.preventDefault();
      const f = ev.target, nome = f.nome.value.trim(), u = normalizar(f.usuario.value), todos = lerUsuarios();
      if (nome.length < 3) return erro(f, "Digite o seu nome completo.");
      if (u.length < 3) return erro(f, "O usuário precisa ter pelo menos 3 letras.");
      if (f.senha.value.length < 4) return erro(f, "A senha precisa ter pelo menos 4 caracteres.");
      if (todos[u]) return erro(f, "Esse usuário já existe neste aparelho. Escolha outro ou entre.");
      todos[u] = { nome, senha: await hash(u, f.senha.value), criado: new Date().toISOString() };
      gravarUsuarios(todos);
      entrar(u);
    });

    tela.querySelector('[data-form="esqueci"]').addEventListener("submit", async (ev) => {
      ev.preventDefault();
      const f = ev.target, u = normalizar(f.usuario.value), todos = lerUsuarios();
      if (!todos[u] || normalizar(todos[u].nome) !== normalizar(f.nome.value))
        return erro(f, "Usuário e nome não conferem com nenhum cadastro deste aparelho.");
      if (f.senha.value.length < 4) return erro(f, "A senha precisa ter pelo menos 4 caracteres.");
      todos[u].senha = await hash(u, f.senha.value);
      gravarUsuarios(todos);
      entrar(u);
    });
  }
})();
