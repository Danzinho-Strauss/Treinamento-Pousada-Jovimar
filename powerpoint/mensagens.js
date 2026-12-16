// Gera o documento Word "Mensagens prontas – Pousada Jovimar"
const fs = require("fs");
const path = require("path");
const {
  Document, Packer, Paragraph, TextRun, HeadingLevel, Table, TableRow, TableCell, WidthType, ShadingType,
  BorderStyle, ImageRun, AlignmentType, Footer, PageNumber, InternalHyperlink, Bookmark, LevelFormat,
} = require("docx");

const MSGS = JSON.parse(fs.readFileSync(path.join(__dirname, "mensagens.json"), "utf8"));
const SAIDA = process.argv[2] || path.join(__dirname, "Mensagens-prontas-Jovimar.docx");
const LOGO = fs.readFileSync("/home/user/pousada-jovimar-treinamento/static/img/logo.png");
const VERDE = "2F7A34", VERDE_ESC = "1C5A24", VERDE_CLARO = "E8F3E3", CINZA = "5F6B62", AMARELO = "FFF3C4";
const FONTE = "Calibri";

// placeholders do site -> colchetes (tudo que se troca fica entre [ ])
const TROCAS = {
  "{saudacao}": "[Bom dia / Boa tarde / Boa noite]",
  "{despedida}": "[um ótimo dia / uma ótima tarde / uma ótima noite]",
  "{nome}": "[nome do hóspede]",
  "{atendente}": "[seu nome]",
};
const ajustar = (t) => Object.entries(TROCAS).reduce((s, [a, b]) => s.split(a).join(b), t);

// Linha de mensagem: o texto fica exatamente como vai para o WhatsApp (com *asteriscos*),
// e o que está em [colchetes] aparece destacado em amarelo.
function linha(t) {
  const partes = t.split(/(\[[^\]]+\])/).filter((p) => p !== "");
  return new Paragraph({
    spacing: { after: 0, line: 300 },
    children: partes.length
      ? partes.map((p) => new TextRun({ text: p, font: FONTE, size: 23, highlight: p.startsWith("[") ? "yellow" : undefined }))
      : [new TextRun({ text: "", font: FONTE, size: 23 })],
  });
}
const LARG = 9638; // largura útil A4 com margens de 2 cm (DXA)
function caixaMensagem(texto) {
  const linhas = ajustar(texto).split("\n").map(linha);
  const borda = { style: BorderStyle.SINGLE, size: 6, color: "BFDDB3" };
  return new Table({
    width: { size: LARG, type: WidthType.DXA }, columnWidths: [LARG],
    rows: [new TableRow({ cantSplit: true, children: [new TableCell({
      width: { size: LARG, type: WidthType.DXA },
      shading: { type: ShadingType.CLEAR, fill: VERDE_CLARO, color: "auto" },
      margins: { top: 160, bottom: 160, left: 220, right: 220 },
      borders: { top: borda, bottom: borda, left: borda, right: borda },
      children: linhas,
    })] })],
  });
}
const p = (runs, o = {}) => new Paragraph({ spacing: { after: 120 }, ...o, children: runs });
const t = (text, o = {}) => new TextRun({ text, font: FONTE, size: 23, ...o });
// texto com **negrito**
const md = (s, o = {}) => s.split(/(\*\*[^*]+\*\*)/).filter(Boolean).map((x) => x.startsWith("**") ? t(x.slice(2, -2), { ...o, bold: true }) : t(x, o));

const categorias = [...new Set(MSGS.map((m) => m.categoria))];
const anc = (m) => "msg" + m.ordem;
const ancCat = (i) => "cat" + i;

const corpo = [];
// ---------------------------------------------------------------- capa
corpo.push(new Paragraph({ alignment: AlignmentType.LEFT, spacing: { after: 200 }, children: [new ImageRun({ type: "png", data: LOGO, transformation: { width: 150, height: 115 }, altText: { title: "Logo", description: "Logo da Pousada Jovimar", name: "logo" } })] }));
corpo.push(new Paragraph({ heading: HeadingLevel.TITLE, children: [t("Mensagens prontas", { size: 52, bold: true, color: VERDE_ESC })] }));
corpo.push(p([t("Atendimento pelo WhatsApp – Pousada Jovimar", { size: 28, color: VERDE })], { spacing: { after: 300 } }));

corpo.push(new Paragraph({ heading: HeadingLevel.HEADING_2, children: [t("Como usar")] }));
const passos = [
  "Encontre a mensagem pelo **índice** abaixo (clique no título) ou com **Ctrl + F**.",
  "Copie **somente o texto da caixa verde**.",
  "Cole no WhatsApp e troque tudo o que estiver em **[colchetes]**, destacado em amarelo: saudação, nome do hóspede, seu nome, datas, valores e códigos.",
  "Confira a mensagem antes de enviar.",
];
passos.forEach((s) => corpo.push(new Paragraph({ numbering: { reference: "passos", level: 0 }, spacing: { after: 80 }, children: md(s) })));
corpo.push(p(md("**Saudação pelo horário:** Bom dia até 11h59 · Boa tarde das 12h às 17h59 · Boa noite a partir das 18h."), { spacing: { before: 160, after: 120 } }));
corpo.push(p(md("**Negrito:** no WhatsApp, o texto entre *asteriscos* aparece em negrito. **Não apague os asteriscos** – eles destacam as informações importantes.")));
corpo.push(p(md("**Padrão da casa:** pode personalizar o nome e os dados em [colchetes], mas **não mude valores, prazos ou políticas** por conta própria. Se nenhuma mensagem servir, peça orientação à gestão.")));
corpo.push(p(md("**Para editar ou criar mensagens:** altere o texto dentro da caixa verde, mantendo o mesmo padrão (emojis, *negrito* e [colchetes]). Para uma mensagem nova, copie uma caixa existente e troque o título e o texto."), { spacing: { after: 240 } }));

// ---------------------------------------------------------------- índice
corpo.push(new Paragraph({ heading: HeadingLevel.HEADING_2, children: [new Bookmark({ id: "indice-topo", children: [t("Índice")] })] }));
categorias.forEach((c, i) => {
  corpo.push(new Paragraph({ spacing: { before: 160, after: 40 }, keepNext: true, children: [new InternalHyperlink({ anchor: ancCat(i), children: [t(c, { bold: true, color: VERDE_ESC })] })] }));
  MSGS.filter((m) => m.categoria === c).forEach((m) => corpo.push(new Paragraph({ spacing: { after: 20 }, indent: { left: 360 }, children: [new InternalHyperlink({ anchor: anc(m), children: [t(`${m.ordem}. ${m.titulo}`, { color: VERDE, underline: {} })] }), ...(m.principal ? [t("  (principal)", { color: CINZA, italics: true, size: 20 })] : [])] })));
});

// ---------------------------------------------------------------- mensagens
categorias.forEach((c, i) => {
  corpo.push(new Paragraph({ heading: HeadingLevel.HEADING_1, pageBreakBefore: i === 0, spacing: { before: i === 0 ? 0 : 480, after: 240 }, children: [new Bookmark({ id: ancCat(i), children: [t(c)] })] }));
  MSGS.filter((m) => m.categoria === c).forEach((m) => {
    corpo.push(new Paragraph({ heading: HeadingLevel.HEADING_2, children: [new Bookmark({ id: anc(m), children: [t(`${m.ordem}. ${m.titulo}`)] }), ...(m.principal ? [t("   PRINCIPAL", { size: 18, bold: true, color: "FFFFFF", shading: { type: ShadingType.CLEAR, fill: "8CC63F", color: "auto" } })] : [])] }));
    corpo.push(new Paragraph({ keepNext: true, spacing: { after: 100 }, children: [t("Quando usar: ", { bold: true, color: CINZA, size: 21 }), t(m.quando, { italics: true, color: CINZA, size: 21 })] }));
    corpo.push(caixaMensagem(m.texto));
    corpo.push(new Paragraph({ spacing: { after: 200 }, children: [new InternalHyperlink({ anchor: "indice-topo", children: [t("voltar ao índice", { size: 18, color: CINZA, underline: {} })] })] }));
  });
});
const doc = new Document({
  creator: "Pousada Jovimar", title: "Mensagens prontas – Pousada Jovimar",
  styles: {
    default: { document: { run: { font: FONTE, size: 23 } } },
    paragraphStyles: [
      { id: "Title", name: "Title", basedOn: "Normal", run: { font: FONTE, size: 52, bold: true, color: VERDE_ESC }, paragraph: { spacing: { before: 0, after: 80 }, keepNext: true } },
      { id: "Heading1", name: "Heading 1", basedOn: "Normal", next: "Normal", quickFormat: true, run: { font: FONTE, size: 36, bold: true, color: VERDE_ESC }, paragraph: { spacing: { before: 0, after: 240 }, keepNext: true, outlineLevel: 0 } },
      { id: "Heading2", name: "Heading 2", basedOn: "Normal", next: "Normal", quickFormat: true, run: { font: FONTE, size: 27, bold: true, color: VERDE }, paragraph: { spacing: { before: 240, after: 60 }, keepNext: true, outlineLevel: 1 } },
    ],
  },
  numbering: { config: [{ reference: "passos", levels: [{ level: 0, format: LevelFormat.DECIMAL, text: "%1.", alignment: AlignmentType.LEFT, style: { paragraph: { indent: { left: 400, hanging: 300 } } } }] }] },
  sections: [{
    properties: { page: { size: { width: 11906, height: 16838 }, margin: { top: 1134, bottom: 1134, left: 1134, right: 1134 } } },
    footers: { default: new Footer({ children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [t("Mensagens prontas · Pousada Jovimar · página ", { size: 18, color: CINZA }), new TextRun({ children: [PageNumber.CURRENT], font: FONTE, size: 18, color: CINZA })] })] }) },
    children: corpo,
  }],
});
Packer.toBuffer(doc).then((b) => { fs.writeFileSync(SAIDA, b); console.log("ok", SAIDA); });
