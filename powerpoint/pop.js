// Gera o "POP – Recepção (Check-in)" no mesmo modelo do documento de mensagens prontas
const fs = require("fs");
const path = require("path");
const {
  Document, Packer, Paragraph, TextRun, HeadingLevel, Table, TableRow, TableCell, WidthType, ShadingType,
  BorderStyle, ImageRun, AlignmentType, Footer, PageNumber, LevelFormat, VerticalAlign,
} = require("docx");

const SAIDA = process.argv[2] || path.join(__dirname, "POP-recepcao.docx");
const LOGO = fs.readFileSync("/home/user/pousada-jovimar-treinamento/static/img/logo.png");
const VERDE = "2F7A34", VERDE_ESC = "1C5A24", VERDE_CLARO = "E8F3E3", LIMAO = "8CC63F", CINZA = "5F6B62";
const FONTE = "Calibri";
const LARG = 9638; // A4 com margens de 2 cm

const t = (text, o = {}) => new TextRun({ text, font: FONTE, size: 23, ...o });
const md = (s, o = {}) => s.split(/(\*\*[^*]+\*\*)/).filter(Boolean).map((x) => x.startsWith("**") ? t(x.slice(2, -2), { ...o, bold: true }) : t(x, o));
const p = (s, o = {}, run = {}) => new Paragraph({ spacing: { after: 120, line: 300 }, ...o, children: typeof s === "string" ? md(s, run) : s });
const h1 = (s) => new Paragraph({ heading: HeadingLevel.HEADING_1, children: [t(s, { size: 32, bold: true, color: VERDE_ESC })] });
const borda = (c = "BFDDB3") => ({ style: BorderStyle.SINGLE, size: 6, color: c });
const bordas = (c) => ({ top: borda(c), bottom: borda(c), left: borda(c), right: borda(c) });

function celula(filhos, w, o = {}) {
  return new TableCell({
    width: { size: w, type: WidthType.DXA }, verticalAlign: VerticalAlign.CENTER,
    shading: { type: ShadingType.CLEAR, fill: o.fill || "FFFFFF", color: "auto" },
    margins: { top: 100, bottom: 100, left: 160, right: 160 }, borders: bordas(o.borda),
    children: filhos,
  });
}
function caixa(filhos, fill = VERDE_CLARO, cor = "BFDDB3") {
  return new Table({ width: { size: LARG, type: WidthType.DXA }, columnWidths: [LARG],
    rows: [new TableRow({ cantSplit: true, children: [new TableCell({ width: { size: LARG, type: WidthType.DXA }, shading: { type: ShadingType.CLEAR, fill, color: "auto" }, margins: { top: 160, bottom: 160, left: 220, right: 220 }, borders: bordas(cor), children: filhos })] })] });
}
const espaco = (n = 160) => new Paragraph({ spacing: { after: n }, children: [] });

// passo numerado: número em círculo verde (tabela de 2 colunas sem bordas)
const SEM = { style: BorderStyle.NONE, size: 0, color: "FFFFFF" };
function passo(n, texto, extra = []) {
  const wNum = 700, wTxt = LARG - wNum;
  return new Table({ width: { size: LARG, type: WidthType.DXA }, columnWidths: [wNum, wTxt],
    rows: [new TableRow({ cantSplit: true, children: [
      new TableCell({ width: { size: wNum, type: WidthType.DXA }, borders: { top: SEM, bottom: SEM, left: SEM, right: SEM }, margins: { top: 60, bottom: 60, left: 0, right: 120 },
        children: [new Paragraph({ alignment: AlignmentType.CENTER, shading: { type: ShadingType.CLEAR, fill: VERDE, color: "auto" }, children: [t(String(n), { bold: true, color: "FFFFFF", size: 26 })] })] }),
      new TableCell({ width: { size: wTxt, type: WidthType.DXA }, borders: { top: SEM, bottom: SEM, left: SEM, right: SEM }, margins: { top: 60, bottom: 60, left: 120, right: 0 },
        children: [p(texto, { spacing: { after: 60, line: 300 } }), ...extra] }),
    ] })] });
}

const corpo = [];
// ---------------------------------------------------------------- cabeçalho
corpo.push(new Paragraph({ spacing: { after: 200 }, children: [new ImageRun({ type: "png", data: LOGO, transformation: { width: 150, height: 115 }, altText: { title: "Logo", description: "Logo da Pousada Jovimar", name: "logo" } })] }));
corpo.push(new Paragraph({ heading: HeadingLevel.TITLE, children: [t("POP – Recepção", { size: 52, bold: true, color: VERDE_ESC })] }));
corpo.push(p([t("Procedimento Operacional Padrão · Atendimento de check-in", { size: 28, color: VERDE })], { spacing: { after: 240 } }));

// ficha do POP
const W1 = 2400, W2 = LARG - W1;
const ficha = [["Setor", "Recepção"], ["Processo", "Atendimento de check-in no balcão"], ["Objetivo", "Receber todos os hóspedes do mesmo jeito: com cordialidade, segurança e todas as informações da estadia."], ["Aplica-se a", "Toda a equipe da recepção, em todos os turnos"], ["Revisão", "Dezembro de 2026"]];
corpo.push(new Table({ width: { size: LARG, type: WidthType.DXA }, columnWidths: [W1, W2],
  rows: ficha.map(([a, b]) => new TableRow({ cantSplit: true, children: [
    celula([p([t(a, { bold: true, color: "FFFFFF" })], { spacing: { after: 0 } })], W1, { fill: VERDE, borda: VERDE }),
    celula([p(b, { spacing: { after: 0 } })], W2, { fill: VERDE_CLARO }),
  ] })) }));
corpo.push(espaco(240));

// ---------------------------------------------------------------- passo a passo
corpo.push(h1("Passo a passo do check-in"));
corpo.push(p("Siga sempre esta ordem:"));
const P = [
  ["**Cumprimente o hóspede** e pergunte **como pode ajudar**."],
  ["Se ele já tiver reserva, pergunte **em nome de quem ela foi feita**."],
  ["Pergunte se é a **primeira vez** dele na pousada ou se **já se hospedou** antes. Isso guia os próximos passos:", "caminhos"],
  ["Peça o **documento de todos os hóspedes** para cópia – **sempre**, tendo ou não cadastro. É padrão da casa."],
  ["Com as cópias feitas, faça a **cobrança pendente da reserva**."],
  ["Informe o horário do **café da manhã (das 7h às 9h)**, a senha do **Wi-Fi** e o número do **WhatsApp** da pousada: **(12) 99140-6609**."],
  ["Mostre no **mapa da pousada** (em frente à recepção) onde fica o **bloco do apartamento**."],
  ["Avise que, ao entrar no quarto, é preciso **colocar a chave no interruptor** para ligar a energia."],
  ["Apresente o nosso **restaurante**: self-service, **pizzas, lanches, porções e bebidas**. Só indicamos restaurantes de fora no **domingo à noite**, quando o nosso não funciona."],
  ["**Entregue a chave** e diga que, para qualquer dúvida, **a equipe está à disposição**."],
];
const Wc = (LARG - 700 - 120) / 2;
const caminhos = new Table({ width: { size: Wc * 2, type: WidthType.DXA }, columnWidths: [Wc, Wc],
  rows: [new TableRow({ cantSplit: true, children: [
    celula([p([t("Já se hospedou antes", { bold: true, color: VERDE_ESC })], { spacing: { after: 40 } }), p("Pegue os dados e **imprima a ficha de cadastro**, que está no sistema **Techside**.", { spacing: { after: 0, line: 280 } })], Wc, { fill: VERDE_CLARO }),
    celula([p([t("Primeira vez", { bold: true, color: VERDE_ESC })], { spacing: { after: 40 } }), p("Peça para preencher a **ficha manual** – o cadastro será feito a partir dela depois. **Uma ficha por quarto.**", { spacing: { after: 0, line: 280 } })], Wc, { fill: VERDE_CLARO }),
  ] })] });
P.forEach(([txt, extra], i) => { corpo.push(passo(i + 1, txt, extra ? [caminhos, espaco(60)] : [])); });
corpo.push(espaco(200));

// ---------------------------------------------------------------- resumo
corpo.push(h1("Informações que o hóspede deve receber"));
const W3 = 3200, W4 = LARG - W3;
const info = [["Café da manhã", "Das 7h às 9h (incluso na diária)"], ["Wi-Fi", "[senha do Wi-Fi]"], ["WhatsApp da pousada", "(12) 99140-6609"], ["Localização do apartamento", "Mostrar no mapa em frente à recepção"], ["Energia do quarto", "Colocar a chave no interruptor"], ["Restaurante", "Self-service, pizzas, lanches, porções e bebidas"]];
corpo.push(new Table({ width: { size: LARG, type: WidthType.DXA }, columnWidths: [W3, W4],
  rows: info.map(([a, b], i) => new TableRow({ cantSplit: true, children: [
    celula([p([t(a, { bold: true, color: VERDE_ESC })], { spacing: { after: 0 } })], W3, { fill: i % 2 ? "FFFFFF" : VERDE_CLARO }),
    celula([p(b.startsWith("[") ? [t(b, { highlight: "yellow" })] : b, { spacing: { after: 0 } })], W4, { fill: i % 2 ? "FFFFFF" : VERDE_CLARO }),
  ] })) }));
corpo.push(espaco(240));

// ---------------------------------------------------------------- toque Jovimar
corpo.push(caixa([
  p([t("Toque Jovimar", { bold: true, color: VERDE_ESC, size: 26 })], { spacing: { after: 80 } }),
  p("Fique à vontade para conversar com o hóspede! Pergunte se ele conhece os **pontos turísticos** da cidade e, se não conhecer, dê algumas sugestões. Conte também que sempre damos **dicas sobre a cidade no nosso Instagram e Facebook**.", { spacing: { after: 0, line: 300 } }),
]));
corpo.push(espaco(200));
corpo.push(p([t("Sinta-se bem, sinta-se em paz.", { bold: true, italics: true, color: VERDE, size: 26 })], { alignment: AlignmentType.CENTER }));

const doc = new Document({
  creator: "Pousada Jovimar", title: "POP – Recepção (check-in) – Pousada Jovimar",
  styles: {
    default: { document: { run: { font: FONTE, size: 23 } } },
    paragraphStyles: [
      { id: "Title", name: "Title", basedOn: "Normal", run: { font: FONTE, size: 52, bold: true, color: VERDE_ESC }, paragraph: { spacing: { before: 0, after: 80 }, keepNext: true } },
      { id: "Heading1", name: "Heading 1", basedOn: "Normal", next: "Normal", quickFormat: true, run: { font: FONTE, size: 32, bold: true, color: VERDE_ESC }, paragraph: { spacing: { before: 240, after: 160 }, keepNext: true, outlineLevel: 0 } },
    ],
  },
  sections: [{
    properties: { page: { size: { width: 11906, height: 16838 }, margin: { top: 1134, bottom: 1134, left: 1134, right: 1134 } } },
    footers: { default: new Footer({ children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [t("POP – Recepção · Pousada Jovimar · página ", { size: 18, color: CINZA }), new TextRun({ children: [PageNumber.CURRENT], font: FONTE, size: 18, color: CINZA })] })] }) },
    children: corpo,
  }],
});
Packer.toBuffer(doc).then((b) => { fs.writeFileSync(SAIDA, b); console.log("ok", SAIDA); });
