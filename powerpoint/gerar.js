// Gera o treinamento da recepção da Pousada Jovimar em PowerPoint (.pptx)
const path = require("path");
const fs = require("fs");
const pptxgen = require("pptxgenjs");
const React = require("react");
const ReactDOMServer = require("react-dom/server");
const sharp = require("sharp");
const fa = require("react-icons/fa");
const { applyTheme } = require(process.env.SKILL + "/scripts/apply_theme.js");

const PROJ = "/home/user/pousada-jovimar-treinamento/static";
const IMG = (f) => path.join(PROJ, "img", f);
const FOTO = (f) => path.join(PROJ, "fotos", f);
const DADOS = JSON.parse(fs.readFileSync(path.join(__dirname, "dados.json"), "utf8"));
const SAIDA = process.argv[2] || path.join(__dirname, "Treinamento-Recepcao-Jovimar.pptx");

const THEME = {
  name: "Pousada Jovimar",
  headFontFace: "Calibri",
  bodyFontFace: "Calibri",
  colors: {
    dk1: "1D2A20", lt1: "FFFFFF", dk2: "1C5A24", lt2: "E8F3E3",
    accent1: "2F7A34", accent2: "8CC63F", accent3: "C0392B", accent4: "F2C14E",
    accent5: "5F6B62", accent6: "E4E8E5", hlink: "2F7A34", folHlink: "1C5A24",
  },
};
const HEX = THEME.colors;

const pres = new pptxgen();
pres.layout = "LAYOUT_WIDE"; // 13,333" x 7,5"
pres.theme = { headFontFace: THEME.headFontFace, bodyFontFace: THEME.bodyFontFace };
pres.title = "Treinamento da Recepção – Pousada Jovimar";
pres.author = "Pousada Jovimar";
pres.company = "Pousada Jovimar";
const C = pres.SchemeColor;
const W = 13.333, M = 0.6, CW = W - 2 * M;

// ---------------------------------------------------------------- ícones
const iconeCache = {};
async function icone(nome, cor = "FFFFFF") {
  const k = nome + cor;
  if (!iconeCache[k]) {
    const svg = ReactDOMServer.renderToStaticMarkup(React.createElement(fa[nome], { color: "#" + cor, size: 256 }));
    const buf = await sharp(Buffer.from(svg)).resize(256, 256).png().toBuffer();
    iconeCache[k] = "image/png;base64," + buf.toString("base64");
  }
  return iconeCache[k];
}
function aspecto(f) { const m = require("child_process").execSync(`python3 -c "from PIL import Image;i=Image.open('${f}');print(i.size[0]/i.size[1])"`); return parseFloat(m); }
const RAZAO = {};
for (const p of ["logo.png", "pocoto-acenando.png", "pocoto-chapeu.png", "pocoto-pensando.png"]) RAZAO[p] = aspecto(IMG(p));

// ---------------------------------------------------------------- texto com **negrito**
function runs(txt, base = {}) {
  const partes = txt.split(/(\*\*[^*]+\*\*)/).filter(Boolean);
  return partes.map((p) => p.startsWith("**") ? { text: p.slice(2, -2), options: { ...base, bold: true } } : { text: p, options: { ...base } });
}
// vários parágrafos: array de strings -> runs com breakLine
function paragrafos(lista, base = {}) {
  const out = [];
  lista.forEach((t, i) => {
    const r = t ? runs(t, base) : [{ text: "", options: { ...base } }];
    if (i < lista.length - 1) r[r.length - 1].options.breakLine = true;
    out.push(...r);
  });
  return out;
}
let nomeSeq = 0;
const nome = (n) => `${n}-${++nomeSeq}`;
function texto(slide, conteudo, o) {
  slide.addText(typeof conteudo === "string" ? runs(conteudo) : conteudo, {
    fontSize: 16, color: C.text1, valign: "top", margin: 0, isTextBox: true, objectName: nome(o.nome || "texto"), ...o,
  });
}
const sombra = () => ({ type: "outer", color: "000000", opacity: 0.12, blur: 6, offset: 2, angle: 90 });

// ---------------------------------------------------------------- layouts
const logoH = 0.72, logoW = logoH * RAZAO["logo.png"];
const rodape = { text: { text: "Treinamento da Recepção  ·  Pousada Jovimar", options: { x: M, y: 7.0, w: 8, h: 0.3, fontSize: 10, color: C.accent5, margin: 0 } } };
pres.defineSlideMaster({
  title: "Capa", background: { color: C.text2 },
  objects: [
    { placeholder: { options: { name: "titulo", type: "title", x: M + 0.2, y: 2.75, w: 7.6, h: 1.6, fontSize: 48, bold: true, color: C.background1, valign: "bottom", align: "left", margin: 0 }, text: "" } },
    { placeholder: { options: { name: "subtitulo", type: "body", x: M + 0.2, y: 4.5, w: 7.6, h: 1.0, fontSize: 22, color: C.background2, valign: "top", align: "left", margin: 0 }, text: "" } },
  ],
});
pres.defineSlideMaster({
  title: "Divisor", background: { color: C.text2 },
  objects: [
    { image: { x: M, y: 0.5, w: logoW * 1.15, h: logoH * 1.15, path: IMG("logo.png"), altText: "Logo da Pousada Jovimar" } },
    { placeholder: { options: { name: "titulo", type: "title", x: M, y: 2.55, w: 7.0, h: 1.7, fontSize: 42, bold: true, color: C.background1, valign: "top", align: "left", margin: 0 }, text: "" } },
    { placeholder: { options: { name: "resumo", type: "body", x: M, y: 4.45, w: 7.0, h: 1.0, fontSize: 20, color: C.background2, valign: "top", align: "left", margin: 0 }, text: "" } },
  ],
});
for (const [t, bg] of [["Conteudo", C.background1], ["Pergunta", C.background2]]) {
  pres.defineSlideMaster({
    title: t, background: { color: bg },
    objects: [
      { image: { x: W - M - logoW, y: 0.3, w: logoW, h: logoH, path: IMG("logo.png"), altText: "Logo da Pousada Jovimar" } },
      { placeholder: { options: { name: "titulo", type: "title", x: M, y: 0.35, w: CW - logoW - 0.4, h: 0.75, fontSize: 32, bold: true, color: C.text2, valign: "middle", align: "left", margin: 0 }, text: "" } },
      rodape,
    ],
    slideNumber: { x: W - M - 0.6, y: 7.0, w: 0.6, h: 0.3, fontSize: 10, color: C.accent5, align: "right" },
  });
}

// ---------------------------------------------------------------- componentes
let secaoAtual = "";
function novo(layout, titulo, notas, antes, tituloOpc = {}) {
  const s = pres.addSlide({ masterName: layout, sectionTitle: secaoAtual });
  if (antes) antes(s);
  if (titulo) s.addText(titulo, { placeholder: "titulo", ...tituloOpc });
  if (notas) s.addNotes(notas);
  return s;
}
function secao(t) { secaoAtual = t; pres.addSection({ title: t }); }

async function circuloIcone(s, ic, x, y, d, fundo = C.accent1, cor = "FFFFFF") {
  s.addShape(pres.shapes.OVAL, { x, y, w: d, h: d, fill: { color: fundo }, line: { color: fundo }, objectName: nome("circulo") });
  const p = d * 0.28;
  s.addImage({ data: await icone(ic, cor), x: x + p, y: y + p, w: d - 2 * p, h: d - 2 * p, altText: "", objectName: nome("icone") });
}
function circuloNum(s, n, x, y, d = 0.55, fundo = C.accent1, cor = C.background1, fs = 18) {
  s.addText(String(n), { shape: pres.shapes.OVAL, x, y, w: d, h: d, fill: { color: fundo }, line: { color: fundo }, color: cor, fontSize: fs, bold: true, align: "center", valign: "middle", margin: 0, objectName: nome("numero") });
}
function cartao(s, x, y, w, h, fill = C.background2, o = {}) {
  s.addShape(pres.shapes.ROUNDED_RECTANGLE, { x, y, w, h, rectRadius: 0.15, fill: { color: fill }, line: { color: o.linha || fill, width: o.linhaW || 1 }, shadow: o.sombra ? sombra() : undefined, objectName: nome(o.nome || "cartao") });
}
function pocoto(s, pose, x, y, h) {
  const f = `pocoto-${pose}.png`;
  s.addImage({ path: IMG(f), x, y, h, w: h * RAZAO[f], altText: "Pocotó, o mascote da Jovimar", objectName: nome("pocoto") });
}
// Dica com ícone de lâmpada
async function dica(s, x, y, w, h, txt, ic = "FaLightbulb", fs = 15) {
  cartao(s, x, y, w, h, C.background2, { nome: "dica" });
  await circuloIcone(s, ic, x + 0.2, y + (h - 0.6) / 2, 0.6, C.accent2, HEX.dk2);
  texto(s, txt, { x: x + 1.0, y: y + 0.12, w: w - 1.2, h: h - 0.24, fontSize: fs, valign: "middle", nome: "dica-texto" });
}
// Lista com ✓ / ✕
async function listaCheck(s, itens, x, y, w, passo = 0.62, fs = 16) {
  for (let i = 0; i < itens.length; i++) {
    const [ok, t] = itens[i];
    const yy = y + i * passo;
    await circuloIcone(s, ok ? "FaCheck" : "FaTimes", x, yy + 0.02, 0.36, ok ? C.accent1 : C.accent3);
    texto(s, t, { x: x + 0.52, y: yy, w: w - 0.52, h: passo - 0.05, fontSize: fs, nome: "item" });
  }
}
// Passos numerados
function passos(s, itens, x, y, w, alturaLinha, inicio = 1, cor = C.accent1, fs = 16) {
  itens.forEach((t, i) => {
    const yy = y + i * alturaLinha;
    circuloNum(s, inicio + i, x, yy, 0.5, cor, C.background1, 16);
    texto(s, t, { x: x + 0.7, y: yy + 0.04, w: w - 0.7, h: alturaLinha - 0.1, fontSize: fs, nome: "passo" });
  });
}
// Cartões de ícones em grade
async function grade(s, itens, colunas, x, y, w, h, gap = 0.27, fsTit = 18, fsSub = 14) {
  const cw = (w - gap * (colunas - 1)) / colunas;
  const linhas = Math.ceil(itens.length / colunas);
  const ch = (h - gap * (linhas - 1)) / linhas;
  for (let i = 0; i < itens.length; i++) {
    const [ic, tit, sub] = itens[i];
    const cx = x + (i % colunas) * (cw + gap), cy = y + Math.floor(i / colunas) * (ch + gap);
    cartao(s, cx, cy, cw, ch);
    const d = Math.min(0.8, ch * 0.34);
    await circuloIcone(s, ic, cx + (cw - d) / 2, cy + 0.22, d);
    texto(s, [{ text: tit, options: { bold: true, fontSize: fsTit, color: C.text2, breakLine: true } }, { text: sub, options: { fontSize: fsSub, color: C.accent5 } }],
      { x: cx + 0.15, y: cy + 0.32 + d, w: cw - 0.3, h: ch - d - 0.45, align: "center", nome: "cartao-texto" });
  }
}
function minSeg(seg) { const m = Math.floor(seg / 60), s = seg % 60; return m ? `${m} min${s ? " " + s + " s" : ""}` : `${s} s`; }

// Slide de divisão de etapa
function divisor(n, etapa, pose) {
  const s = novo("Divisor", etapa.titulo, `Etapa ${n} – ${etapa.titulo}. ${etapa.resumo}`);
  s.addText(n === "final" ? "ETAPA FINAL" : `ETAPA ${n} DE 10`, { x: M, y: 2.0, w: 6, h: 0.45, fontSize: 18, bold: true, color: C.accent2, charSpacing: 3, margin: 0, isTextBox: true, objectName: nome("etapa-rotulo") });
  s.addText(etapa.resumo, { placeholder: "resumo" });
  // balão de fala
  s.addShape(pres.shapes.ROUNDED_RECTANGLE, { x: 8.0, y: 0.75, w: 4.75, h: 2.3, rectRadius: 0.2, fill: { color: C.background1 }, line: { color: C.accent2, width: 2.5 }, objectName: nome("balao") });
  s.addShape(pres.shapes.ISOSCELES_TRIANGLE, { x: 10.55, y: 3.02, w: 0.45, h: 0.35, rotate: 180, fill: { color: C.background1 }, line: { color: C.background1 }, objectName: nome("balao-ponta") });
  texto(s, etapa.fala, { x: 8.25, y: 0.9, w: 4.25, h: 2.0, fontSize: 17, valign: "middle", nome: "fala-pocoto" });
  const h = 3.75;
  pocoto(s, pose, 10.75 - (h * RAZAO[`pocoto-${pose}.png`]) / 2, 3.45, h);
  return s;
}

// Slide de vídeo
function slideVideo(m, i, total) {
  const s = novo("Conteudo", m.titulo, `Vídeo: ${m.titulo} (${minSeg(m.duracao)}). ${m.descricao} Clique no vídeo para reproduzir.`);
  const vx = M, vy = 1.45, vw = 8.3, vh = vw * 9 / 16;
  const capa = path.join(PROJ, "videos", "capas", path.basename(m.arquivo).replace(".mp4", ".jpg"));
  s.addShape(pres.shapes.RECTANGLE, { x: vx, y: vy, w: vw, h: vh, fill: { color: C.text1 }, line: { color: C.text1 }, objectName: nome("video-fundo") });
  s.addMedia({ type: "video", path: path.join(PROJ, m.arquivo), cover: "image/jpeg;base64," + fs.readFileSync(capa).toString("base64"), x: vx, y: vy, w: vw, h: vh, objectName: nome("video") });
  const rx = vx + vw + 0.4, rw = W - M - rx;
  texto(s, [{ text: total > 1 ? `VÍDEO ${i} DE ${total}` : "VÍDEO", options: { bold: true, color: C.accent1, fontSize: 14, charSpacing: 2 } }], { x: rx, y: vy, w: rw, h: 0.35 });
  texto(s, m.descricao, { x: rx, y: vy + 0.5, w: rw, h: 1.9, fontSize: 18 });
  cartao(s, rx, vy + 2.55, rw, 0.6);
  texto(s, [{ text: "Duração: ", options: { color: C.accent5 } }, { text: minSeg(m.duracao), options: { bold: true, color: C.text2 } }], { x: rx + 0.2, y: vy + 2.55, w: rw - 0.4, h: 0.6, fontSize: 16, valign: "middle" });
  texto(s, "Clique no vídeo para assistir. Se der, pause e repita o passo no sistema junto com um colega.", { x: rx, y: vy + 3.4, w: rw, h: 1.2, fontSize: 14, color: C.accent5 });
  return s;
}

// Slide de pergunta
const letras = ["a", "b", "c", "d"];
function slidePergunta(titulo, p) {
  const ok = p.correta;
  const opc = letras.map((l) => p["opcao_" + l]);
  const s = novo("Pergunta", titulo, `Resposta correta: ${ok.toUpperCase()}) ${p["opcao_" + ok]}\n${p.explicacao}`);
  texto(s, p.pergunta, { x: M, y: 1.5, w: CW - 2.0, h: 1.25, fontSize: 26, bold: true, valign: "middle", nome: "pergunta" });
  pocoto(s, "pensando", W - M - 1.35 * RAZAO["pocoto-pensando.png"], 1.3, 1.35);
  const cw = (CW - 0.3) / 2, ch = 1.6;
  opc.forEach((t, i) => {
    const x = M + (i % 2) * (cw + 0.3), y = 3.05 + Math.floor(i / 2) * (ch + 0.3);
    cartao(s, x, y, cw, ch, C.background1, { sombra: true, nome: "opcao" });
    circuloNum(s, letras[i].toUpperCase(), x + 0.3, y + (ch - 0.65) / 2, 0.65, C.accent1, C.background1, 20);
    texto(s, t, { x: x + 1.2, y: y + 0.15, w: cw - 1.45, h: ch - 0.3, fontSize: 18, valign: "middle", nome: "opcao-texto" });
  });
  return s;
}

const perguntasEtapa = (n) => DADOS.perguntas.find((p) => p.etapa_id === n);
const videosEtapa = (n) => DADOS.midias.filter((m) => m.etapa_id === n);
const ET = DADOS.etapas;

(async () => {
  // ============================================================ ABERTURA
  secao("Abertura");
  {
    const s = novo("Capa", "Treinamento da Recepção", "Boas-vindas ao treinamento da recepção da Pousada Jovimar. Este material pode ser editado no PowerPoint.", (s) => {
      s.background = { path: FOTO("vista-aerea.jpg") };
      s.addShape(pres.shapes.RECTANGLE, { x: 0, y: 0, w: W, h: 7.5, fill: { color: C.text2, transparency: 18 }, line: { color: C.text2, transparency: 100 }, objectName: nome("sobreposicao") });
    });
    s.addImage({ path: IMG("logo.png"), x: M + 0.2, y: 0.7, h: 1.75, w: 1.75 * RAZAO["logo.png"], altText: "Logo da Pousada Jovimar", objectName: nome("logo") });
    s.addText("Bem-vindo(a) à Família Jovimar", { placeholder: "subtitulo" });
    texto(s, "Aparecida – SP  ·  Sinta-se bem, sinta-se em paz.", { x: M + 0.2, y: 6.55, w: 8, h: 0.4, fontSize: 16, color: C.background2 });
    pocoto(s, "acenando", 8.35, 1.6, 5.4);
  }
  {
    const s = novo("Conteudo", "Como funciona o treinamento", "São 10 etapas. Cada uma termina com uma pergunta rápida (a resposta está nas anotações do slide). No final há uma avaliação com 10 questões gerais: acertando 7 ou mais, o treinamento está concluído.");
    pocoto(s, "chapeu", M + 0.1, 1.7, 4.6);
    const x0 = 3.55, cw = (W - M - x0 - 0.4) / 2;
    ET.forEach((e, i) => {
      const x = x0 + Math.floor(i / 5) * (cw + 0.4), y = 1.5 + (i % 5) * 0.86;
      circuloNum(s, e.ordem, x, y, 0.58);
      texto(s, [{ text: e.titulo, options: { bold: true, color: C.text2, fontSize: 17 } }], { x: x + 0.78, y: y - 0.02, w: cw - 0.78, h: 0.62, valign: "middle" });
    });
    await dica(s, x0, 5.95, W - M - x0, 0.85, "Cada etapa termina com uma **pergunta rápida**. No final: **avaliação com 10 questões** – acertando **7 ou mais**, você conclui o treinamento.", "FaFlagCheckered");
  }

  // ============================================================ ETAPA 1
  secao("1. Bem-vindo(a)");
  divisor(1, ET[0], "acenando");
  slideVideo(videosEtapa(1)[0], 1, 1);
  {
    const s = novo("Conteudo", "A Pousada Jovimar", "Apresente a pousada: localização, público, tradição tropeira e o lema.");
    texto(s, paragrafos([
      "A **Pousada Jovimar** fica em **Aparecida – SP**, a cerca de **3,5 km do Santuário Nacional**, e recebe romeiros, famílias e grupos em busca de **fé, descanso e lazer**.",
      "",
      "Nossa história tem raízes na **tradição tropeira** – e isso aparece em tudo: no Pocotó, nas nossas festas e no jeito acolhedor de receber.",
      "",
      "A recepção é o **primeiro sorriso** que o hóspede encontra.",
    ], { fontSize: 18 }), { x: M, y: 1.5, w: 6.0, h: 3.6, nome: "sobre" });
    cartao(s, M, 5.3, 6.0, 1.4, C.text2);
    texto(s, [{ text: "NOSSO LEMA", options: { bold: true, fontSize: 13, color: C.accent2, charSpacing: 2, breakLine: true } }, { text: "Sinta-se bem, sinta-se em paz.", options: { bold: true, italic: true, fontSize: 26, color: C.background1 } }], { x: M + 0.3, y: 5.42, w: 5.4, h: 1.15, valign: "middle", nome: "lema" });
    const fotos = [["piscina.jpg", "Piscinas"], ["recepcao.jpg", "Recepção"], ["jardins.jpg", "Ruas e jardins"], ["noite.jpg", "A Jovimar à noite"]];
    const gx = 7.0, gw = (W - M - gx - 0.2) / 2, gh = 2.5;
    fotos.forEach(([f, leg], i) => {
      const x = gx + (i % 2) * (gw + 0.2), y = 1.5 + Math.floor(i / 2) * (gh + 0.2);
      s.addImage({ path: FOTO(f), x, y, w: gw, h: gh, sizing: { type: "cover", w: gw, h: gh }, altText: leg, objectName: nome("foto") });
    });
  }
  await (async () => {
    const s = novo("Conteudo", "O que oferecemos", "Tudo o que o hóspede encontra na pousada. Saber de cor ajuda a vender e a orientar.");
    await grade(s, [
      ["FaSwimmingPool", "Piscinas", "adulto e infantil"],
      ["FaCoffee", "Café da manhã", "incluso na diária, das 7h às 9h"],
      ["FaUtensils", "Restaurante", "self-service R$ 52,00, pizzas, lanches, porções e bebidas"],
      ["FaChild", "Parquinho", "diversão para as crianças"],
      ["FaCar", "Estacionamento", "dentro da pousada"],
      ["FaWifi", "Internet grátis", "em toda a pousada"],
      ["FaPaw", "Pet friendly", "pets são hóspedes queridos"],
      ["FaConciergeBell", "Recepção 24h", "sempre alguém para ajudar"],
    ], 4, M, 1.5, CW, 5.25);
  })();
  await (async () => {
    const s = novo("Conteudo", "Nossos apartamentos", "Três categorias. Todos com ar-condicionado, frigobar, TV, cama box e banheiro privativo.");
    const pw = 5.5, ph = 3.4;
    s.addImage({ path: FOTO("apartamentos.jpg"), x: M, y: 1.5, w: pw, h: ph, sizing: { type: "cover", w: pw, h: ph }, altText: "Blocos de apartamentos", objectName: nome("foto") });
    texto(s, "Todos com **ar-condicionado, frigobar, TV, cama box e banheiro privativo**. Fornecemos roupa de cama, edredom e toalhas.", { x: M, y: 5.1, w: pw, h: 1.5, fontSize: 17 });
    const cx = M + pw + 0.45, cw = W - M - cx;
    [["Standard", "Conforto e praticidade."], ["Superior", "Mais amplo, com sacada (varanda) e pia de cozinha."], ["Master", "Mais amplo e moderno, com sacada e banheiro maior."]].forEach(([n, d], i) => {
      const y = 1.5 + i * 1.3;
      cartao(s, cx, y, cw, 1.1);
      circuloNum(s, i + 1, cx + 0.25, y + 0.25, 0.6, C.accent2, C.text2);
      texto(s, [{ text: n, options: { bold: true, fontSize: 20, color: C.text2, breakLine: true } }, { text: d, options: { fontSize: 15 } }], { x: cx + 1.1, y: y + 0.1, w: cw - 1.3, h: 0.9, valign: "middle" });
    });
    await dica(s, cx, 5.5, cw, 1.15, "**Lembre-se:** você é a vitrine da pousada. O jeito que o hóspede é recebido define a lembrança que ele leva para casa.");
  })();
  slidePergunta("Pergunta rápida · Etapa 1", perguntasEtapa(1));

  // ============================================================ ETAPA 2
  secao("2. Conduta e segurança");
  divisor(2, ET[1], "pensando");
  await (async () => {
    const s = novo("Conteudo", "Condutas inaceitáveis", "Estas atitudes não são aceitas em nenhuma hipótese. O Código de Conduta completo fica na recepção.");
    const itens = [
      "Uso de **violência**.",
      "**Roubo ou uso incorreto** de qualquer bem de propriedade da Pousada Jovimar.",
      "**Divulgação de informações** pessoais, confidenciais ou de direito exclusivo; **interrupção não profissional** no local de trabalho.",
      "**Falsificação de registros**, incluindo informações de trabalho, entradas e saídas, relatórios de despesas etc.",
      "**Dormir** no trabalho.",
      "Uso não autorizado ou **compartilhamento de senhas ou contas**.",
      "Agir de modo inadequado enquanto **representa a Pousada Jovimar** em qualquer evento social ou **rede social**.",
    ];
    const cw = (CW - 0.4) / 2;
    passos(s, itens.slice(0, 4), M, 1.5, cw, 1.28, 1, C.accent3);
    passos(s, itens.slice(4), M + cw + 0.4, 1.5, cw, 1.28, 5, C.accent3);
    await dica(s, M + cw + 0.4, 5.4, cw, 1.25, "**O Código de Conduta completo fica na recepção.** Leia com atenção e tire suas dúvidas com a liderança.", "FaBook");
  })();
  await (async () => {
    const s = novo("Conteudo", "Para a segurança de todos", "Estrutura de segurança da pousada.");
    texto(s, "Para a segurança de hóspedes e equipe, temos na pousada:", { x: M, y: 1.5, w: CW, h: 0.5, fontSize: 18 });
    await grade(s, [
      ["FaFireExtinguisher", "Extintores", "em todos os blocos de apartamentos, áreas comuns e cozinhas"],
      ["FaVideo", "Mais de 32 câmeras", "espalhadas por toda a pousada"],
      ["FaUserShield", "Brigadistas", "equipe treinada para emergências"],
      ["FaFirstAid", "Primeiros socorros", "kit disponível"],
    ], 4, M, 2.3, CW, 3.9, 0.3, 20, 16);
  })();
  slidePergunta("Pergunta rápida · Etapa 2", perguntasEtapa(2));

  // ============================================================ ETAPA 3
  secao("3. Apresentação pessoal");
  divisor(3, ET[2], "chapeu");
  await (async () => {
    const s = novo("Conteudo", "Comunicado – regulamento interno", "Leia o comunicado com a equipe. As regras valem para todos da recepção.");
    const lw = 5.3;
    cartao(s, M, 1.5, lw, 5.2, C.text2);
    texto(s, paragrafos([
      "**COMUNICADO – RECEPÇÃO | REGULAMENTO INTERNO**",
      "",
      "Equipe!",
      "",
      "Reforçamos algumas orientações importantes do nosso **regulamento interno**, que devem ser seguidas por **todos da equipe da recepção**.",
      "",
      "Nosso cuidado com a apresentação pessoal também faz parte da **organização e da imagem da Pousada Jovimar**. Obrigado pela atenção, compreensão e comprometimento!",
    ], { color: C.background1, fontSize: 17 }), { x: M + 0.35, y: 1.8, w: lw - 0.7, h: 4.7, nome: "comunicado" });
    const rx = M + lw + 0.45, rw = W - M - rx;
    circuloNum(s, 1, rx, 1.55, 0.6, C.accent2, C.text2, 20);
    texto(s, [{ text: "Cabelos", options: { bold: true, fontSize: 24, color: C.text2 } }], { x: rx + 0.8, y: 1.55, w: rw - 0.8, h: 0.6, valign: "middle" });
    texto(s, "Durante o expediente, mantenha a **parte da frente presa e organizada**. Isso traz mais praticidade ao dia a dia e evita que os fios atrapalhem os atendimentos.", { x: rx, y: 2.45, w: rw, h: 1.3, fontSize: 18 });
    await listaCheck(s, [
      [true, "Preferência: **coque** ou **trança**"],
      [true, "Também vale **piranha** com parte do cabelo solta – desde que a **frente esteja bem presa**"],
    ], rx, 4.0, rw, 0.9, 18);
  })();
  await (async () => {
    const s = novo("Conteudo", "Uniformes – escala de utilização", "Feriados seguem a regra do fim de semana: uniforme novo.");
    circuloNum(s, 2, M, 1.55, 0.6, C.accent2, C.text2, 20);
    texto(s, [{ text: "Qual uniforme usar em cada dia", options: { bold: true, fontSize: 24, color: C.text2 } }], { x: M + 0.8, y: 1.55, w: 8, h: 0.6, valign: "middle" });
    const lw = 8.6;
    [[C.accent6, "Segunda a quarta-feira", "Uniforme antigo", C.text1], [C.background2, "Quinta, sexta, sábado, domingo e **feriados**", "Uniforme novo (verde-claro)", C.text2]].forEach(([cor, dias, uni, tc], i) => {
      const y = 2.5 + i * 1.95;
      cartao(s, M, y, lw, 1.65, cor);
      texto(s, [{ text: "DIAS", options: { bold: true, fontSize: 13, color: C.accent5, charSpacing: 2, breakLine: true } }, ...runs(dias, { fontSize: 20 })], { x: M + 0.35, y: y + 0.2, w: 3.9, h: 1.25, valign: "middle" });
      texto(s, [{ text: "UNIFORME", options: { bold: true, fontSize: 13, color: C.accent5, charSpacing: 2, breakLine: true } }, { text: uni, options: { bold: true, fontSize: 22, color: tc } }], { x: M + 4.45, y: y + 0.2, w: lw - 4.7, h: 1.25, valign: "middle" });
    });
    pocoto(s, "pensando", 10.2, 2.7, 3.9);
    texto(s, "Feriado segue a regra do fim de semana!", { x: 9.6, y: 1.55, w: 3.1, h: 1.0, fontSize: 16, bold: true, color: C.accent1, align: "center", valign: "middle" });
  })();
  await (async () => {
    const s = novo("Conteudo", "Calças, bermudas e calçados", "Calça jeans escura (ou bermuda abaixo do joelho) e calçado fechado.");
    const cw = (CW - 0.5) / 2;
    const blocos = [
      [3, "Calças e bermudas", "Padrão: **calça jeans**, de preferência **azul-escuro ou preta**.", [[true, "Bermuda: somente com comprimento **abaixo dos joelhos**"], [false, "Leggings"], [false, "Calças de tons claros ou coloridos"], [false, "Tecidos muito finos"]]],
      [4, "Calçados", "O uso de **calçados fechados é obrigatório**.", [[true, "Sandálias fechadas estão autorizadas"], [false, "Rasteirinhas"], [false, "Papetes abertas"]]],
    ];
    for (let i = 0; i < 2; i++) {
      const [n, tit, intro, itens] = blocos[i];
      const x = M + i * (cw + 0.5);
      cartao(s, x, 1.5, cw, 5.2);
      circuloNum(s, n, x + 0.3, 1.75, 0.6, C.accent2, C.text2, 20);
      texto(s, [{ text: tit, options: { bold: true, fontSize: 24, color: C.text2 } }], { x: x + 1.1, y: 1.75, w: cw - 1.4, h: 0.6, valign: "middle" });
      texto(s, intro, { x: x + 0.3, y: 2.6, w: cw - 0.6, h: 0.9, fontSize: 18 });
      await listaCheck(s, itens, x + 0.3, 3.6, cw - 0.6, 0.72, 18);
    }
  })();
  slidePergunta("Pergunta rápida · Etapa 3", perguntasEtapa(3));

  // ============================================================ ETAPA 4
  secao("4. POP da Recepção");
  divisor(4, ET[3], "chapeu");
  await (async () => {
    const s = novo("Conteudo", "Check-in: chegada do hóspede", "POP (Procedimento Operacional Padrão) do check-in, passos 1 a 4. O documento original do POP está no arquivo POP-recepcao.docx.");
    const lw = 6.3;
    passos(s, [
      "**Cumprimente o hóspede** e pergunte **como pode ajudar**.",
      "Se ele já tiver reserva, pergunte **em nome de quem ela foi feita**.",
      "Pergunte se é a **primeira vez** dele na pousada ou se **já se hospedou** antes – isso guia os próximos passos.",
      "Peça o **documento de todos os hóspedes** para cópia – **sempre**, tendo ou não cadastro. É padrão da casa.",
    ], M, 1.55, lw, 1.3);
    const rx = M + lw + 0.45, rw = W - M - rx;
    texto(s, [{ text: "PASSO 3: DOIS CAMINHOS", options: { bold: true, fontSize: 14, color: C.accent1, charSpacing: 2 } }], { x: rx, y: 1.55, w: rw, h: 0.4 });
    [["FaRedo", "Já se hospedou antes", "Pegue os dados e **imprima a ficha de cadastro**, que está no sistema **Techside**."], ["FaFileSignature", "Primeira vez", "Peça para preencher a **ficha manual** – o cadastro será feito a partir dela depois. **Uma ficha por quarto.**"]].forEach(([ic, t, d], i) => {
      const y = 2.1 + i * 2.35;
      cartao(s, rx, y, rw, 2.1);
      texto(s, [{ text: t, options: { bold: true, fontSize: 20, color: C.text2, breakLine: true } }, ...runs(d, { fontSize: 17 })], { x: rx + 1.25, y: y + 0.2, w: rw - 1.5, h: 1.7, valign: "middle" });
    });
    for (let i = 0; i < 2; i++) await circuloIcone(s, i ? "FaFileSignature" : "FaRedo", rx + 0.3, 2.1 + i * 2.35 + 0.7, 0.7);
  })();
  await (async () => {
    const s = novo("Conteudo", "Check-in: informações e entrega da chave", "POP do check-in, passos 5 a 10.");
    const cw = (CW - 0.4) / 2;
    passos(s, [
      "Com as cópias feitas, faça a **cobrança pendente da reserva**.",
      "Informe o horário do **café da manhã (7h às 9h)**, a senha do **Wi-Fi** e o **WhatsApp** da pousada: **(12) 99140-6609**.",
      "Mostre no **mapa da pousada** (em frente à recepção) onde fica o **bloco do apartamento**.",
    ], M, 1.55, cw, 1.3, 5);
    passos(s, [
      "Avise que, ao entrar no quarto, é preciso **colocar a chave no interruptor** para ligar a energia.",
      "Apresente o **restaurante**: self-service, **pizzas, lanches, porções e bebidas**. (Restaurantes de fora, só no **domingo à noite**.)",
      "**Entregue a chave** e diga que, para qualquer dúvida, **a equipe está à disposição**.",
    ], M + cw + 0.4, 1.55, cw, 1.3, 8);
    await dica(s, M, 5.6, CW, 1.1, "**Toque Jovimar:** converse com o hóspede! Pergunte se ele conhece os **pontos turísticos** da cidade e dê sugestões. Conte que sempre damos **dicas sobre a cidade no Instagram e no Facebook**.", "FaHeart");
  })();
  slidePergunta("Pergunta rápida · Etapa 4", perguntasEtapa(4));

  // ============================================================ ETAPA 5
  secao("5. Atendimento ao cliente");
  divisor(5, ET[4], "acenando");
  await (async () => {
    const s = novo("Conteudo", "Os pilares do nosso atendimento", "Na Jovimar o hóspede é recebido como visita em casa.");
    texto(s, "Na Jovimar, o hóspede é recebido como **visita em casa**: com **carinho, atenção e respeito** – no balcão, no telefone ou no WhatsApp.", { x: M, y: 1.5, w: CW, h: 0.9, fontSize: 20 });
    await grade(s, [
      ["FaSmile", "Cordialidade", "sorriso, contato visual e “bom dia” sempre"],
      ["FaAssistiveListeningSystems", "Escuta ativa", "deixe o hóspede terminar de falar"],
      ["FaBolt", "Agilidade", "resolva ou encaminhe – nunca deixe sem resposta"],
      ["FaComments", "Linguagem", "clara, educada e sem gírias"],
    ], 4, M, 2.7, CW, 3.9, 0.3, 22, 17);
  })();
  await (async () => {
    const s = novo("Conteudo", "Atendimento pelo WhatsApp", "Sequência padrão do atendimento pelo WhatsApp. As mensagens prontas estão no documento Mensagens prontas.");
    const cw = (CW - 0.4) / 2;
    passos(s, [
      "**Comece com a Saudação inicial**: apresente-se pelo nome e diga que é da Pousada Jovimar.",
      "Para o orçamento, colete: **nome completo, datas de entrada e saída, número de pessoas (e idade das crianças), pets e refeições**.",
      "Logo depois da primeira mensagem, avise que a plataforma **não recebe mensagens editadas**.",
    ], M, 1.55, cw, 1.65);
    passos(s, [
      "Ao enviar o orçamento, lembre que o link **vale por até 2 horas** e que **orçamento não é reserva**: só confirma com o pagamento.",
      "Se o cliente disser que vai pensar, encerre com cordialidade e deixe a porta aberta.",
      "**Finalize com o Encerramento** padrão: “Sinta-se bem, sinta-se em paz.”",
    ], M + cw + 0.4, 1.55, cw, 1.65, 4);
  })();
  await (async () => {
    const s = novo("Conteudo", "Por que padronizar as mensagens", "Várias pessoas atendem o mesmo WhatsApp. Para o hóspede, quem responde é sempre a Pousada Jovimar.");
    const lw = 7.4;
    texto(s, "Várias pessoas atendem o mesmo WhatsApp, em horários diferentes. Para o hóspede, quem responde é sempre **a Pousada Jovimar**.", { x: M, y: 1.5, w: lw, h: 0.95, fontSize: 18 });
    await listaCheck(s, [
      [true, "**Mesma voz, qualquer atendente:** o mesmo cuidado de manhã, à tarde ou à noite."],
      [true, "**Informação certa:** horários, valores e políticas já conferidos. Evita promessas erradas."],
      [true, "**Imagem profissional:** texto revisado e o importante em negrito."],
      [true, "**Agilidade:** copiar e colar é mais rápido, ninguém fica esperando."],
      [true, "**Continuidade:** quem assume a conversa segue o mesmo padrão."],
    ], M, 2.65, lw, 0.82, 17);
    const rx = M + lw + 0.45, rw = W - M - rx;
    cartao(s, rx, 1.5, rw, 5.2, C.text2);
    texto(s, [{ text: "A REGRA", options: { bold: true, fontSize: 14, color: C.accent2, charSpacing: 2 } }], { x: rx + 0.35, y: 1.75, w: rw - 0.7, h: 0.4 });
    const regras = [["FaCheck", C.accent2, "Pode personalizar", "o nome do hóspede e o que está em [colchetes]."], ["FaTimes", C.accent3, "Não mude", "valores, prazos ou políticas por conta própria."], ["FaQuestion", C.accent4, "Na dúvida", "se nenhuma mensagem servir, peça orientação à gestão."]];
    for (let i = 0; i < 3; i++) {
      const [ic, cor, t, d] = regras[i], y = 2.35 + i * 1.4;
      await circuloIcone(s, ic, rx + 0.35, y + 0.05, 0.55, cor, i === 2 ? HEX.dk1 : "FFFFFF");
      texto(s, [{ text: t, options: { bold: true, fontSize: 19, color: C.background1, breakLine: true } }, { text: d, options: { fontSize: 16, color: C.background2 } }], { x: rx + 1.1, y, w: rw - 1.4, h: 1.2 });
    }
  })();
  await (async () => {
    const s = novo("Conteudo", "Quando o hóspede está insatisfeito", "Quatro passos para transformar uma reclamação em um bom atendimento.");
    const itens = [["FaAssistiveListeningSystems", "Escute com calma", "sem interromper e sem levar para o lado pessoal."], ["FaHandHoldingHeart", "Demonstre empatia", "“Entendo, sinto muito pelo transtorno.”"], ["FaTools", "Busque a solução", "ou acione o responsável imediatamente."], ["FaClipboardCheck", "Dê retorno", "ao hóspede e registre a ocorrência."]];
    const gap = 0.55, cw = (CW - 3 * gap) / 4, y = 2.0, ch = 4.0;
    for (let i = 0; i < 4; i++) {
      const [ic, t, d] = itens[i], x = M + i * (cw + gap);
      cartao(s, x, y, cw, ch);
      circuloNum(s, i + 1, x + 0.25, y + 0.25, 0.5, C.accent2, C.text2, 16);
      await circuloIcone(s, ic, x + (cw - 1.0) / 2, y + 0.75, 1.0);
      texto(s, [{ text: t, options: { bold: true, fontSize: 20, color: C.text2, breakLine: true } }, { text: d, options: { fontSize: 16 } }], { x: x + 0.2, y: y + 1.95, w: cw - 0.4, h: 1.9, align: "center" });
      if (i < 3) s.addShape(pres.shapes.RIGHT_ARROW, { x: x + cw + 0.1, y: y + ch / 2 - 0.2, w: gap - 0.2, h: 0.4, fill: { color: C.accent2 }, line: { color: C.accent2 }, objectName: nome("seta") });
    }
  })();
  slidePergunta("Pergunta rápida · Etapa 5", perguntasEtapa(5));

  // ============================================================ ETAPA 6
  secao("6. Políticas e informações");
  divisor(6, ET[5], "pensando");
  await (async () => {
    const s = novo("Conteudo", "Horários", "Depois do horário de saída é registrada automaticamente uma nova diária. Entrada antecipada ou saída mais tarde dependem da disponibilidade do dia.");
    const big = [["FaSignInAlt", "Check-in", "a partir das 14h"], ["FaSignOutAlt", "Check-out", "até as 12h"]];
    const bw = (CW - 0.3) / 2;
    for (let i = 0; i < 2; i++) {
      const [ic, t, v] = big[i], x = M + i * (bw + 0.3);
      cartao(s, x, 1.5, bw, 1.6, C.text2);
      await circuloIcone(s, ic, x + 0.35, 1.95, 0.75, C.accent2, HEX.dk2);
      texto(s, [{ text: t.toUpperCase(), options: { bold: true, fontSize: 14, color: C.accent2, charSpacing: 2, breakLine: true } }, { text: v, options: { bold: true, fontSize: 32, color: C.background1 } }], { x: x + 1.35, y: 1.6, w: bw - 1.6, h: 1.4, valign: "middle" });
    }
    const ref = [["FaCoffee", "Café da manhã", "7h às 9h"], ["FaUtensils", "Almoço", "11h30 às 14h"], ["FaMoon", "Jantar", "18h30 às 21h"]];
    const rw = (CW - 0.6) / 3;
    for (let i = 0; i < 3; i++) {
      const [ic, t, v] = ref[i], x = M + i * (rw + 0.3);
      cartao(s, x, 3.4, rw, 1.35);
      await circuloIcone(s, ic, x + 0.3, 3.75, 0.65);
      texto(s, [{ text: t, options: { fontSize: 16, color: C.accent5, breakLine: true } }, { text: v, options: { bold: true, fontSize: 24, color: C.text2 } }], { x: x + 1.15, y: 3.5, w: rw - 1.3, h: 1.15, valign: "middle" });
    }
    await dica(s, M, 5.1, CW, 1.55, "Depois do horário de saída, é registrada **automaticamente uma nova diária**. Entrada antecipada ou saída mais tarde **dependem da disponibilidade** do dia – quando possível, oferecemos sem custo adicional, mas o hóspede deve confirmar com a recepção.", "FaClock", 16);
  })();
  await (async () => {
    const s = novo("Conteudo", "Crianças, pets e pagamento", "Valores e formas de pagamento.");
    const lw = 5.9;
    texto(s, [{ text: "Crianças e pets", options: { bold: true, fontSize: 22, color: C.text2 } }], { x: M, y: 1.5, w: lw, h: 0.5 });
    const hd = { bold: true, color: C.background1, fill: { color: C.accent1 }, fontSize: 16 };
    const cel = (t, o = {}) => ({ text: runs(t, { fontSize: 16 }), options: { fill: { color: C.background2 }, ...o } });
    s.addTable([
      [{ text: "Quem", options: hd }, { text: "Valor", options: hd }],
      [cel("Crianças de 0 a 4 anos"), cel("**Cortesia**")],
      [cel("Crianças de 5 a 9 anos", { fill: { color: C.background1 } }), cel("**50%** do valor", { fill: { color: C.background1 } })],
      [cel("Pets"), cel("**R$ 35,00** por pet, por diária")],
    ], { x: M, y: 2.1, w: lw, colW: [2.9, 3.0], rowH: 0.55, border: { type: "solid", pt: 1, color: HEX.lt2 }, valign: "middle", margin: 0.1, objectName: nome("tabela-criancas") });
    texto(s, "Pets podem ficar no apartamento com o tutor e há **espaço sinalizado** para eles nos ambientes de refeição.", { x: M, y: 4.5, w: lw, h: 1.0, fontSize: 16 });
    const rx = M + lw + 0.45, rw = W - M - rx;
    texto(s, [{ text: "Pagamento", options: { bold: true, fontSize: 22, color: C.text2 } }], { x: rx, y: 1.5, w: rw, h: 0.5 });
    await listaCheck(s, [
      [true, "**50% de depósito** para confirmar a reserva e **50% no check-in**"],
      [true, "Ou **parcelado em até 6x sem juros** no ato da reserva"],
      [true, "Cartão de crédito, transferência bancária ou PIX"],
      [false, "Não aceitamos cheques"],
    ], rx, 2.15, rw, 0.68, 16);
    await dica(s, rx, 5.0, rw, 1.7, "Pré-reserva **sem pagamento** é cancelada automaticamente **24 horas** após o aviso. O **financeiro** funciona de **segunda a sexta, das 8h às 17h**.", "FaClock", 15);
  })();
  await (async () => {
    const s = novo("Conteudo", "Política de cancelamento", "Vale para reservas com pagamento antecipado (Deliberação Normativa n.º 165/95 da EMBRATUR).");
    texto(s, "Para reservas com **pagamento antecipado**:", { x: M, y: 1.5, w: CW, h: 0.45, fontSize: 18 });
    const hd = { bold: true, color: C.background1, fill: { color: C.accent1 }, fontSize: 18 };
    const linha = (a, b, cor, i) => [{ text: runs(a, { fontSize: 18 }), options: { fill: { color: i % 2 ? C.background1 : C.background2 } } }, { text: runs(b, { fontSize: 18, color: cor }), options: { fill: { color: i % 2 ? C.background1 : C.background2 } } }];
    s.addTable([
      [{ text: "Aviso de cancelamento", options: hd }, { text: "O que acontece", options: hd }],
      linha("Mais de **14 dias** antes do check-in", "Estorno de **100%** ou crédito de 100% para usar em até 12 meses", C.text1, 0),
      linha("Mais de **7 dias** antes", "Estorno de **50%** ou crédito de 50% para usar em até 12 meses", C.text1, 1),
      linha("Menos de **7 dias** antes", "**Sem estorno e sem crédito**", C.accent3, 2),
      linha("Menos de **24h** ou não comparecimento (no show)", "**Sem estorno e sem crédito**", C.accent3, 3),
    ], { x: M, y: 2.1, w: CW, colW: [5.2, CW - 5.2], rowH: 0.72, border: { type: "solid", pt: 1, color: HEX.lt2 }, valign: "middle", margin: 0.15, objectName: nome("tabela-cancelamento") });
    await dica(s, M, 5.85, CW, 0.85, "O crédito é **em valor**, e não em número de diárias (o tarifário muda por temporada e feriados).", "FaInfo");
  })();
  await (async () => {
    const s = novo("Conteudo", "Restaurante", "Comida caseira, tipicamente mineira. Não abrimos para o jantar aos domingos.");
    const pw = 5.3, ph = 3.4;
    s.addImage({ path: FOTO("cafe-da-manha.jpg"), x: M, y: 1.5, w: pw, h: ph, sizing: { type: "cover", w: pw, h: ph }, altText: "Café da manhã da pousada", objectName: nome("foto") });
    texto(s, "Comida caseira, **tipicamente mineira**.", { x: M, y: 5.1, w: pw, h: 0.5, fontSize: 18 });
    const rx = M + pw + 0.45, rw = W - M - rx;
    await listaCheck(s, [
      [true, "**Café da manhã:** das 7h às 9h (incluso na diária)"],
      [true, "**Almoço:** das 11h30 às 14h  ·  **Jantar:** das 18h30 às 21h"],
      [true, "**Self-service:** R$ 52,00 por adulto"],
      [true, "Também temos **pizzas, lanches, porções e bebidas**"],
      [false, "**Não abrimos para o jantar aos domingos**"],
      [true, "No meio da semana, as refeições não entram no pacote: o hóspede acerta direto no restaurante"],
    ], rx, 1.55, rw, 0.68, 16);
    await dica(s, M, 5.75, CW, 0.95, "**Na área da piscina** é proibido consumir bebidas que não tenham sido compradas na pousada.", "FaSwimmingPool");
  })();
  slidePergunta("Pergunta rápida · Etapa 6", perguntasEtapa(6));

  // ============================================================ ETAPA 7
  secao("7. Techotel – Reservas");
  divisor(7, ET[6], "pensando");
  await (async () => {
    const s = novo("Conteudo", "O sistema Techotel", "Assista aos vídeos a seguir, na ordem.");
    texto(s, "O **Techotel** (da **Techside**) é o sistema da recepção. No **mapa** você vê todos os apartamentos e as reservas por dia. Nesta etapa você aprende tudo sobre **reservas**.", { x: M, y: 1.5, w: 8.2, h: 1.6, fontSize: 20 });
    await dica(s, M, 3.4, 8.2, 1.4, "**Walk-in** é usado para dar entrada em hóspedes **sem reserva**, que chegam **direto no balcão**.", "FaWalking", 18);
    await dica(s, M, 5.1, 8.2, 1.5, "**Dica do Pocotó:** pause o vídeo e repita o passo no sistema, acompanhado de um colega. Aprender fazendo fixa muito mais!", "FaLightbulb", 18);
    pocoto(s, "chapeu", 10.0, 1.6, 5.0);
  })();
  videosEtapa(7).forEach((m, i, a) => slideVideo(m, i + 1, a.length));
  slidePergunta("Pergunta rápida · Etapa 7", perguntasEtapa(7));

  // ============================================================ ETAPA 8
  secao("8. Techotel – Hospedagem");
  divisor(8, ET[7], "acenando");
  await (async () => {
    const s = novo("Conteudo", "Rotinas de hospedagem", "Do cadastro antes da chegada até o check-out.");
    texto(s, "As rotinas do hóspede **dentro da pousada**: do **cadastro** antes da chegada até o **check-out**.", { x: M, y: 1.5, w: CW, h: 0.6, fontSize: 20 });
    const itens = [["FaLaptop", "Web check-in", "Enviamos ao hóspede um **link para preencher o cadastro** antes de chegar (em nome do responsável pela reserva – é obrigatório). Depois é só **importar o cadastro web** para o apartamento."], ["FaExclamationTriangle", "PEND (pendência)", "Quando acontece algum **problema ou erro em uma reserva**, ela é colocada em **pendência**. Depois, o **setor responsável** analisa e resolve."], ["FaCashRegister", "Conta especial", "Normalmente usada no **fechamento de caixa**."]];
    const cw = (CW - 0.6) / 3;
    for (let i = 0; i < 3; i++) {
      const [ic, t, d] = itens[i], x = M + i * (cw + 0.3);
      cartao(s, x, 2.4, cw, 4.3);
      await circuloIcone(s, ic, x + 0.3, 2.7, 0.8);
      texto(s, [{ text: t, options: { bold: true, fontSize: 22, color: C.text2 } }], { x: x + 1.3, y: 2.7, w: cw - 1.5, h: 0.8, valign: "middle" });
      texto(s, d, { x: x + 0.3, y: 3.75, w: cw - 0.6, h: 2.8, fontSize: 17 });
    }
  })();
  videosEtapa(8).forEach((m, i, a) => slideVideo(m, i + 1, a.length));
  slidePergunta("Pergunta rápida · Etapa 8", perguntasEtapa(8));

  // ============================================================ ETAPA 9
  secao("9. Foco – Reservas online");
  divisor(9, ET[8], "pensando");
  await (async () => {
    const s = novo("Conteudo", "A plataforma Foco", "Reservas online, orçamentos e tarifário.");
    texto(s, "O **Foco** é a plataforma onde gerenciamos as **reservas online**, os **orçamentos** e o **tarifário** – os valores das diárias de cada tipo de apartamento.", { x: M, y: 1.5, w: CW, h: 1.0, fontSize: 20 });
    await listaCheck(s, [
      [true, "E-mail para colocar nos orçamentos do Foco: **orcamentosenviados@pousadajovimar.com.br**"],
      [true, "O link do orçamento **vale por até 2 horas**"],
      [true, "Pagamento no cartão: o hóspede cadastra o cartão pelo link e **avisa o atendente**, que faz a **cobrança manual** na plataforma"],
    ], M, 2.8, CW, 0.85, 18);
    await dica(s, M, 5.6, CW, 1.1, "**Cuidado:** alterações no tarifário mudam os preços que os clientes veem. Confira tudo antes de salvar e, na dúvida, chame a liderança.", "FaExclamationTriangle", 17);
  })();
  videosEtapa(9).forEach((m, i, a) => slideVideo(m, i + 1, a.length));
  slidePergunta("Pergunta rápida · Etapa 9", perguntasEtapa(9));

  // ============================================================ ETAPA 10
  secao("10. Mensagens aos hóspedes");
  divisor(10, { ...ET[9], resumo: "Mensagens oficiais para copiar e colar no WhatsApp.", fala: "Facilita a vida, né? São as nossas mensagens oficiais, prontinhas. É só copiar, ajustar e colar!" }, "acenando");
  await (async () => {
    const s = novo("Conteudo", "Como usar as mensagens prontas", "As mensagens ficam no documento Word 'Mensagens prontas – Pousada Jovimar', que pode ser editado por qualquer pessoa da equipe.");
    const lw = 7.3;
    passos(s, [
      "Abra o documento **Mensagens prontas – Pousada Jovimar** (Word).",
      "Procure a mensagem pelo **índice** ou com **Ctrl + F**.",
      "Copie o texto da **caixa verde** e troque tudo o que estiver em **[colchetes]** (destacado em amarelo): saudação, nomes, datas e valores.",
      "Cole no WhatsApp e confira antes de enviar.",
    ], M, 1.55, lw, 1.2);
    const rx = M + lw + 0.45, rw = W - M - rx;
    cartao(s, rx, 1.5, rw, 5.2, C.text2);
    texto(s, [{ text: "NEGRITO NO WHATSAPP", options: { bold: true, fontSize: 14, color: C.accent2, charSpacing: 2 } }], { x: rx + 0.35, y: 1.75, w: rw - 0.7, h: 0.4 });
    texto(s, paragrafos(["O texto entre *asteriscos* aparece em **negrito** no WhatsApp.", "", "Por isso as mensagens prontas têm asteriscos: **não apague**, eles destacam as informações importantes.", "", "Use **Bom dia** até 11h59, **Boa tarde** das 12h às 17h59 e **Boa noite** a partir das 18h."], { color: C.background1, fontSize: 17 }), { x: rx + 0.35, y: 2.3, w: rw - 0.7, h: 4.2 });
  })();
  await (async () => {
    const s = novo("Conteudo", "As duas mensagens principais", "Todo atendimento começa com a Saudação inicial e termina com o Encerramento.");
    const cw = (CW - 0.5) / 2;
    const msgs = [["Saudação inicial", "Primeira mensagem de todo atendimento", ["Bom dia / Boa tarde / Boa noite, tudo bem?", "", "Sou [seu nome], da **Pousada Jovimar**, e darei continuidade ao seu atendimento. Será um prazer ajudá-lo(a)! 🤠✨"]], ["Encerramento", "Última mensagem, para fechar a conversa", ["Fico à disposição para esclarecer qualquer dúvida e auxiliar em sua reserva. 🤠🙏", "", "**Sinta-se bem, sinta-se em paz.**"]]];
    for (let i = 0; i < 2; i++) {
      const [t, q, linhas] = msgs[i], x = M + i * (cw + 0.5);
      await circuloIcone(s, "FaWhatsapp", x, 1.55, 0.65);
      texto(s, [{ text: t, options: { bold: true, fontSize: 22, color: C.text2, breakLine: true } }, { text: q, options: { fontSize: 15, color: C.accent5 } }], { x: x + 0.85, y: 1.45, w: cw - 0.85, h: 0.9, valign: "middle" });
      cartao(s, x, 2.65, cw, 3.9, C.background2, { linha: HEX.accent2, linhaW: 1.5 });
      texto(s, paragrafos(linhas, { fontSize: 19 }), { x: x + 0.35, y: 2.9, w: cw - 0.7, h: 3.4, nome: "mensagem" });
    }
  })();
  slidePergunta("Pergunta rápida · Etapa 10", perguntasEtapa(10));

  // ============================================================ AVALIAÇÃO FINAL
  secao("Avaliação final");
  divisor("final", { titulo: "Avaliação final", resumo: "10 questões gerais. Acertando 7 ou mais, você conclui o treinamento.", fala: "Chegou a hora! São 10 questões sobre tudo o que você aprendeu. Anote suas respostas e confira no gabarito. Boa sorte!" }, "acenando");
  const finais = DADOS.perguntas.filter((p) => p.etapa_id === null);
  finais.forEach((p, i) => slidePergunta(`Avaliação final · Questão ${i + 1} de ${finais.length}`, p));
  const tabelaGabarito = (s, lista, rotulo, nomes) => {
    const hd = { bold: true, color: C.background1, fill: { color: C.accent1 }, fontSize: 16 };
    const linhas = [[{ text: rotulo, options: { ...hd, align: "center" } }, ...(nomes ? [{ text: "Tema", options: hd }] : []), { text: "Resposta correta", options: hd }]];
    lista.forEach((p, i) => {
      const f = { fill: { color: i % 2 ? C.background1 : C.background2 } };
      linhas.push([{ text: String(i + 1), options: { ...f, bold: true, align: "center" } }, ...(nomes ? [{ text: nomes[i], options: f }] : []), { text: `${p.correta.toUpperCase()}) ${p["opcao_" + p.correta]}`, options: { ...f, bold: true, color: C.text2 } }]);
    });
    const colW = nomes ? [1.0, 4.0, CW - 5.0] : [1.3, CW - 1.3];
    s.addTable(linhas, { x: M, y: 1.4, w: CW, colW, fontSize: 15, rowH: 0.46, border: { type: "solid", pt: 1, color: HEX.lt2 }, valign: "middle", margin: 0.08, objectName: nome("gabarito") });
  };
  tabelaGabarito(novo("Conteudo", "Gabarito da avaliação final", "Aprovação com 7 acertos ou mais. A explicação de cada resposta está nas anotações do slide da questão."), finais, "Questão");
  tabelaGabarito(novo("Conteudo", "Respostas das perguntas rápidas", "Respostas das perguntas do fim de cada etapa. A explicação está nas anotações de cada slide de pergunta."), DADOS.perguntas.filter((p) => p.etapa_id !== null), "Etapa", ET.map((e) => e.titulo));
  {
    const s = novo("Capa", [{ text: "Obrigado!", options: { breakLine: true } }, { text: "Seja bem-vindo(a)!" }], "Encerramento do treinamento.", null, { fontSize: 40 });
    s.addText("Você agora faz parte da Família Jovimar. Conte sempre com a equipe – e lembre-se: sinta-se bem, sinta-se em paz.", { placeholder: "subtitulo" });
    s.addImage({ path: IMG("logo.png"), x: M + 0.2, y: 0.7, h: 1.5, w: 1.5 * RAZAO["logo.png"], altText: "Logo da Pousada Jovimar", objectName: nome("logo") });
    const contatos = [["FaWhatsapp", "WhatsApp (12) 99140-6609"], ["FaPhone", "Telefone (12) 3105-3627"], ["FaInstagram", "@pousada_jovimar"], ["FaMapMarkerAlt", "Rua Itajubá, 30 – Itaguaçu – Aparecida/SP"]];
    for (let i = 0; i < 4; i++) {
      const x = M + 0.2 + (i % 2) * 4.0, y = 5.75 + Math.floor(i / 2) * 0.6;
      await circuloIcone(s, contatos[i][0], x, y, 0.42, C.accent2, HEX.dk2);
      texto(s, contatos[i][1], { x: x + 0.55, y: y - 0.02, w: 3.4, h: 0.46, fontSize: 14, color: C.background1, valign: "middle" });
    }
    pocoto(s, "acenando", 8.35, 1.6, 5.4);
  }

  await pres.writeFile({ fileName: SAIDA });
  await applyTheme(SAIDA, THEME);
  console.log("ok", SAIDA);
})().catch((e) => { console.error(e); process.exit(1); });
