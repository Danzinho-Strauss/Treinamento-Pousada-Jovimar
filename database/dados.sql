-- =============================================================
--  Conteúdo do treinamento – edite aqui e rode:  python build.py
--  Dica: dentro de textos, um apóstrofo se escreve com dois: ''
-- =============================================================

-- -------------------------------------------------------------
--  INFORMAÇÕES GERAIS
-- -------------------------------------------------------------
INSERT INTO info (chave, valor) VALUES
('nome',          'Pousada Jovimar'),
('cidade',        'Aparecida – SP'),
('endereco',      'Rua Itajubá, 30 – Bairro Itaguaçu – CEP 12570-000 – Aparecida/SP'),
('drive_pasta',   'https://drive.google.com/drive/folders/1QJ66r_lx3FDN3iMIMbajfcTKKsazQOv4'),
('telefone',      '(12) 3105-3627'),
('telefone_link', 'tel:+551231053627'),
('whatsapp',      '(12) 99140-6609'),
('whatsapp_link', 'https://wa.me/5512991406609'),
('instagram',     'https://www.instagram.com/pousada_jovimar/'),
('mapa',          'https://maps.app.goo.gl/qz9TF2USXjTPHpx56');

-- -------------------------------------------------------------
--  FOTOS  (arquivos em static/fotos/)
-- -------------------------------------------------------------
INSERT INTO fotos (ordem, arquivo, legenda) VALUES
( 1, 'vista-aerea.jpg',   'Vista aérea da pousada'),
( 2, 'piscina.jpg',       'Piscinas'),
( 3, 'apartamentos.jpg',  'Blocos de apartamentos'),
( 4, 'jardins.jpg',       'Nossas ruas e jardins'),
( 5, 'parquinho.jpg',     'Parquinho infantil'),
( 6, 'recepcao.jpg',      'Recepção'),
( 7, 'cafe-da-manha.jpg', 'Café da manhã completo'),
( 8, 'pet-friendly.jpg',  'Pet friendly'),
( 9, 'natureza.jpg',      'Natureza e animais'),
(10, 'festa-junina.jpg',  'Festa de São João'),
(11, '20-anos.jpg',       'Eventos e tradição tropeira'),
(12, 'noite.jpg',         'A Jovimar à noite');

-- -------------------------------------------------------------
--  ETAPAS
-- -------------------------------------------------------------
INSERT INTO etapas (id, ordem, slug, titulo, resumo, fala_pocoto, conteudo_html) VALUES

(1, 1, 'bem-vindo', 'Bem-vindo(a) à Família Jovimar',
 'Vídeo de integração, nossa estrutura e tudo o que oferecemos.',
 'Ôôô, seja bem-vindo(a)! Eu sou o Pocotó, o mascote da Jovimar. Dá o play no vídeo de integração e vem conhecer a nossa casa!',
 '<p class="lead">A <strong>Pousada Jovimar</strong> fica em <strong>Aparecida – SP</strong>, a cerca de <strong>3,5 km do Santuário Nacional</strong>, e recebe romeiros, famílias e grupos em busca de <strong>fé, descanso e lazer</strong>. Nossa história tem raízes na <strong>tradição tropeira</strong> – e isso aparece em tudo: no Pocotó, nas nossas festas e no jeito acolhedor de receber. A recepção é o <strong>primeiro sorriso</strong> que o hóspede encontra.</p>
<p>Nosso lema: <strong>“Sinta-se bem, sinta-se em paz.”</strong></p>

<h3>O que oferecemos</h3>
<div class="grid-icones">
  <div class="mini-card"><strong>Piscinas</strong><small>adulto e infantil</small></div>
  <div class="mini-card"><strong>Café da manhã</strong><small>incluso na diária, das 7h às 9h</small></div>
  <div class="mini-card"><strong>Restaurante</strong><small>self-service R$ 52,00, pizzas, lanches, porções e bebidas</small></div>
  <div class="mini-card"><strong>Parquinho</strong><small>diversão para as crianças</small></div>
  <div class="mini-card"><strong>Estacionamento</strong><small>dentro da pousada</small></div>
  <div class="mini-card"><strong>Internet grátis</strong><small>em toda a pousada</small></div>
  <div class="mini-card"><strong>Pet friendly</strong><small>pets são hóspedes queridos</small></div>
  <div class="mini-card"><strong>Recepção 24h</strong><small>sempre alguém para ajudar</small></div>
</div>

<h3>Nossos apartamentos</h3>
<p>Todos com <strong>ar-condicionado, frigobar, TV, cama box e banheiro privativo</strong>. Fornecemos roupa de cama, edredom e toalhas.</p>
<table class="tabela">
  <tr><th>Categoria</th><th>Diferencial</th></tr>
  <tr><td><strong>Standard</strong></td><td>Conforto e praticidade.</td></tr>
  <tr><td><strong>Superior</strong></td><td>Mais amplo, com sacada (varanda) e pia de cozinha.</td></tr>
  <tr><td><strong>Master</strong></td><td>Mais amplo e moderno, com sacada e banheiro maior.</td></tr>
</table>

<div class="dica"><strong>Lembre-se:</strong> você é a vitrine da pousada. O jeito que o hóspede é recebido define a lembrança que ele leva para casa.</div>'),

(2, 2, 'conduta-e-seguranca', 'Código de conduta e segurança',
 'O que não fazemos de jeito nenhum e como cuidamos de todos.',
 'Agora é papo sério, hein! Confiança e segurança são a base de tudo aqui na Jovimar.',
 '<h3>Condutas inaceitáveis</h3>
<ol class="passos passos-alerta">
  <li>Uso de <strong>violência</strong>.</li>
  <li><strong>Roubo ou uso incorreto</strong> de qualquer bem de propriedade da Pousada Jovimar.</li>
  <li><strong>Divulgação de informações</strong> pessoais, confidenciais ou de direito exclusivo; <strong>interrupção não profissional</strong> no local de trabalho.</li>
  <li><strong>Falsificação de registros</strong>, incluindo informações de trabalho, registros de entradas e saídas, relatórios de despesas etc.</li>
  <li><strong>Dormir</strong> no trabalho.</li>
  <li>Uso não autorizado ou <strong>compartilhamento de senhas ou contas</strong>.</li>
  <li>Agir de modo inadequado enquanto <strong>representa a Pousada Jovimar</strong> em qualquer evento social ou <strong>rede social</strong>.</li>
</ol>
<div class="dica"><strong>O Código de Conduta completo fica na recepção.</strong> Leia com atenção e tire suas dúvidas com a liderança.</div>

<h3>Para a segurança de todos, temos na pousada</h3>
<div class="grid-icones">
  <div class="mini-card"><strong>Extintores</strong><small>em todos os blocos de apartamentos, áreas comuns e cozinhas</small></div>
  <div class="mini-card"><strong>Mais de 32 câmeras</strong><small>espalhadas por toda a pousada</small></div>
  <div class="mini-card"><strong>Brigadistas</strong><small>equipe treinada para emergências</small></div>
  <div class="mini-card"><strong>Primeiros socorros</strong><small>kit disponível</small></div>
</div>'),

(3, 3, 'apresentacao-pessoal', 'Apresentação pessoal',
 'Regulamento interno: cabelos, uniformes, calças e calçados.',
 'Cuidar da aparência também é cuidar do hóspede! Olha só o nosso regulamento e confere qual uniforme é o de hoje.',
 '<div class="comunicado">
  <div class="comunicado-topo">COMUNICADO – RECEPÇÃO | REGULAMENTO INTERNO</div>
  <p>Equipe!</p>
  <p>Reforçamos algumas orientações importantes do nosso <strong>regulamento interno</strong>, que devem ser seguidas por <strong>todos da equipe da recepção</strong>.</p>
</div>

<div id="uniforme-hoje" class="uniforme-hoje"></div>

<div class="regras">
  <div class="regra">
    <div class="regra-num">1</div>
    <div>
      <h3>Cabelos</h3>
      <p>Durante o expediente, mantenha a <strong>parte da frente presa e organizada</strong>. Isso traz mais praticidade ao dia a dia e evita que os fios atrapalhem os atendimentos.</p>
      <ul class="check">
        <li class="ok">Preferência: <strong>coque</strong> ou <strong>trança</strong></li>
        <li class="ok">Também vale <strong>piranha</strong> com parte do cabelo solta – desde que a <strong>frente esteja bem presa</strong></li>
      </ul>
    </div>
  </div>

  <div class="regra">
    <div class="regra-num">2</div>
    <div>
      <h3>Uniformes – escala de utilização</h3>
      <table class="escala">
        <tr><th>Dia</th><th>Uniforme</th></tr>
        <tr><td>Segunda a quarta-feira</td><td><span class="tag tag-antigo">Uniforme antigo</span></td></tr>
        <tr><td>Quinta, sexta, sábado, domingo e <strong>feriados</strong></td><td><span class="tag tag-novo">Uniforme novo (verde-claro)</span></td></tr>
      </table>
    </div>
  </div>

  <div class="regra">
    <div class="regra-num">3</div>
    <div>
      <h3>Calças e bermudas</h3>
      <p>Padrão: <strong>calça jeans</strong>, de preferência <strong>azul-escuro ou preta</strong>.</p>
      <ul class="check">
        <li class="ok">Bermuda: somente com comprimento <strong>abaixo dos joelhos</strong></li>
        <li class="nao">Leggings</li>
        <li class="nao">Calças de tons claros ou coloridos</li>
        <li class="nao">Tecidos muito finos</li>
      </ul>
    </div>
  </div>

  <div class="regra">
    <div class="regra-num">4</div>
    <div>
      <h3>Calçados</h3>
      <p>O uso de <strong>calçados fechados é obrigatório</strong>.</p>
      <ul class="check">
        <li class="ok">Sandálias fechadas estão autorizadas</li>
        <li class="nao">Rasteirinhas</li>
        <li class="nao">Papetes abertas</li>
      </ul>
    </div>
  </div>
</div>

<div class="dica">Contamos com a colaboração de todos para que essas orientações sejam respeitadas no dia a dia. <strong>Nosso cuidado com a apresentação pessoal também faz parte da organização e da imagem da Pousada Jovimar.</strong> Obrigado pela atenção, compreensão e comprometimento!</div>'),

(4, 4, 'pop-recepcao', 'POP da Recepção – Check-in',
 'O passo a passo oficial para receber o hóspede no balcão.',
 'O POP é o nosso manual de bolso! Seguindo esse passo a passo, todo hóspede é recebido do mesmo jeito caprichado.',
 '<p class="lead">O <strong>POP (Procedimento Operacional Padrão)</strong> mostra, passo a passo, como fazemos o <strong>atendimento de check-in</strong>. Siga sempre esta ordem:</p>

<ol class="passos">
  <li><strong>Cumprimente o hóspede</strong> e pergunte <strong>como pode ajudar</strong>.</li>
  <li>Se ele já tiver reserva, pergunte <strong>em nome de quem ela foi feita</strong>.</li>
  <li>Pergunte se é a <strong>primeira vez</strong> dele na pousada ou se <strong>já se hospedou</strong> antes – isso guia os próximos passos.
    <div class="caminhos">
      <div><strong>Já se hospedou antes</strong>Pegue os dados e <strong>imprima a ficha de cadastro</strong>, que está no sistema <strong>Techside</strong>.</div>
      <div><strong>Primeira vez</strong>Peça para preencher a <strong>ficha manual</strong> – o cadastro será feito a partir dela depois. <strong>Uma ficha por quarto.</strong></div>
    </div>
  </li>
  <li>Peça o <strong>documento de todos os hóspedes</strong> para cópia – <strong>sempre</strong>, tendo ou não cadastro. É padrão da casa.</li>
  <li>Com as cópias feitas, faça a <strong>cobrança pendente da reserva</strong>.</li>
  <li>Informe o horário do <strong>café da manhã (das 7h às 9h)</strong>, a senha do <strong>Wi-Fi</strong> e o número do <strong>WhatsApp</strong> da pousada: <strong>(12) 99140-6609</strong>.</li>
  <li>Mostre no <strong>mapa da pousada</strong> (em frente à recepção) onde fica o <strong>bloco do apartamento</strong>.</li>
  <li>Avise que, ao entrar no quarto, é preciso <strong>colocar a chave no interruptor</strong> para ligar a energia.</li>
  <li>Apresente o nosso <strong>restaurante</strong>: self-service, <strong>pizzas, lanches, porções e bebidas</strong>. (Só indicamos restaurantes de fora no <strong>domingo à noite</strong>, quando o nosso não funciona.)</li>
  <li><strong>Entregue a chave</strong> e diga que, para qualquer dúvida, <strong>a equipe está à disposição</strong>.</li>
</ol>

<div class="dica"><strong>Toque Jovimar:</strong> fique à vontade para conversar com o hóspede! Pergunte se ele conhece os <strong>pontos turísticos</strong> da cidade e, se não conhecer, dê algumas sugestões. Conte também que sempre damos <strong>dicas sobre a cidade no nosso Instagram e Facebook</strong>.</div>'),

(5, 5, 'atendimento-ao-cliente', 'Atendimento ao cliente',
 'Como tratar o hóspede no balcão e no WhatsApp.',
 'Aqui é onde a mágica acontece! Hóspede bem tratado sempre volta – e ainda traz a família inteira.',
 '<p class="lead">Na Jovimar, o hóspede é recebido como visita em casa: com <strong>carinho, atenção e respeito</strong> – no balcão, no telefone ou no WhatsApp.</p>

<div class="grid-icones">
  <div class="mini-card"><strong>Cordialidade</strong><small>sorriso, contato visual e “bom dia” sempre</small></div>
  <div class="mini-card"><strong>Escuta ativa</strong><small>deixe o hóspede terminar de falar</small></div>
  <div class="mini-card"><strong>Agilidade</strong><small>resolva ou encaminhe – nunca deixe sem resposta</small></div>
  <div class="mini-card"><strong>Linguagem</strong><small>clara, educada e sem gírias</small></div>
</div>

<h3>Atendimento pelo WhatsApp</h3>
<ol class="passos">
  <li><strong>Apresente-se</strong> pelo nome e diga que é da Pousada Jovimar.</li>
  <li>Para fazer o orçamento, colete: <strong>nome completo, datas de entrada e saída, número de pessoas (e idade das crianças), pets e refeições</strong>.</li>
  <li>Logo depois da primeira mensagem, avise que a nossa plataforma <strong>não recebe mensagens editadas</strong>.</li>
  <li>Ao enviar o orçamento, lembre que o link <strong>vale por até 2 horas</strong> (tarifas dinâmicas) e que <strong>orçamento não é reserva</strong>: a reserva só é confirmada com o pagamento.</li>
  <li>Se o cliente disser que vai pensar, encerre com cordialidade e deixe a porta aberta.</li>
  <li>Use sempre as <a href="mensagens.html"><strong>mensagens prontas</strong></a> – elas garantem o padrão da casa.</li>
</ol>

<h3>Quando o hóspede está insatisfeito</h3>
<ol class="passos">
  <li><strong>Escute com calma</strong>, sem interromper e sem levar para o lado pessoal.</li>
  <li><strong>Demonstre empatia:</strong> “Entendo, sinto muito pelo transtorno.”</li>
  <li><strong>Busque a solução</strong> ou acione o responsável imediatamente.</li>
  <li><strong>Dê retorno</strong> ao hóspede e registre a ocorrência.</li>
</ol>'),

(6, 6, 'politicas-e-informacoes', 'Políticas e informações',
 'Horários, crianças, pets, pagamento, cancelamento e restaurante.',
 'Essas informações o hóspede pergunta toda hora. Quem sabe de cor atende muito mais rápido!',
 '<h3>Entrada e saída</h3>
<div class="horarios">
  <div><small>Check-in</small><strong>a partir das 14h</strong></div>
  <div><small>Check-out</small><strong>até as 12h</strong></div>
</div>
<p>Depois do horário de saída, é registrada <strong>automaticamente uma nova diária</strong>. Entrada antecipada ou saída mais tarde <strong>dependem da disponibilidade</strong> do dia – quando possível, oferecemos sem custo adicional, mas o hóspede deve confirmar com a recepção.</p>

<h3>Crianças e pets</h3>
<table class="tabela">
  <tr><th>Quem</th><th>Valor</th></tr>
  <tr><td>Crianças de 0 a 4 anos</td><td><strong>Cortesia</strong></td></tr>
  <tr><td>Crianças de 5 a 9 anos</td><td><strong>50%</strong> do valor</td></tr>
  <tr><td>Pets</td><td><strong>R$ 35,00</strong> por pet, por diária</td></tr>
</table>
<p>Pets podem ficar no apartamento com o tutor e há <strong>espaço sinalizado</strong> para eles nos ambientes de refeição.</p>

<h3>Pagamento</h3>
<ul class="check">
  <li class="ok"><strong>50% de depósito</strong> para confirmar a reserva e <strong>50% no check-in</strong></li>
  <li class="ok">Ou <strong>parcelado em até 6x sem juros</strong> no ato da reserva</li>
  <li class="ok">Cartão de crédito, transferência bancária ou PIX</li>
  <li class="nao">Não aceitamos cheques</li>
</ul>
<p>Pré-reserva <strong>sem pagamento</strong> é cancelada automaticamente <strong>24 horas</strong> após o aviso. O <strong>financeiro</strong> funciona de <strong>segunda a sexta, das 8h às 17h</strong>.</p>

<h3>Política de cancelamento (pagamento antecipado)</h3>
<table class="tabela">
  <tr><th>Aviso de cancelamento</th><th>O que acontece</th></tr>
  <tr><td>Mais de <strong>14 dias</strong> antes do check-in</td><td>Estorno de <strong>100%</strong> ou crédito de 100% para usar em até 12 meses</td></tr>
  <tr><td>Mais de <strong>7 dias</strong> antes</td><td>Estorno de <strong>50%</strong> ou crédito de 50% para usar em até 12 meses</td></tr>
  <tr><td>Menos de <strong>7 dias</strong> antes</td><td>Sem estorno e sem crédito</td></tr>
  <tr><td>Menos de <strong>24h</strong> ou não comparecimento (<em>no show</em>)</td><td>Sem estorno e sem crédito</td></tr>
</table>
<p>O crédito é <strong>em valor</strong>, e não em número de diárias (o tarifário muda por temporada e feriados).</p>

<h3>Restaurante</h3>
<p>Comida caseira, <strong>tipicamente mineira</strong>. O <strong>self-service custa R$ 52,00</strong> por adulto, e também temos <strong>pizzas, lanches, porções e bebidas</strong>. <strong>Não abrimos para o jantar aos domingos.</strong> No meio da semana, as refeições não entram no pacote: o hóspede acerta direto no restaurante.</p>

<div class="dica"><strong>Na área da piscina</strong> é proibido consumir bebidas que não tenham sido compradas na pousada.</div>'),

(7, 7, 'techotel-reservas', 'Techotel – Reservas',
 'Criar, confirmar e cancelar reservas, walk-in e previsão de ocupação.',
 'Hora de ficar craque no Techotel! Assiste aos vídeos na ordem e, se der, pratica junto com um colega.',
 '<p class="lead">O <strong>Techotel</strong> (da <strong>Techside</strong>) é o sistema da recepção. No <strong>mapa</strong> você vê todos os apartamentos e as reservas por dia. Nesta etapa você aprende tudo sobre <strong>reservas</strong>.</p>
<div class="dica"><strong>Walk-in</strong> é usado para dar entrada em hóspedes <strong>sem reserva</strong>, que chegam <strong>direto no balcão</strong>.</div>
<div class="dica"><strong>Dica do Pocotó:</strong> pause o vídeo e repita o passo no sistema, acompanhado de um colega. Aprender fazendo fixa muito mais!</div>'),

(8, 8, 'techotel-hospedagem', 'Techotel – Hospedagem',
 'Cadastro web, check-in e check-out, contas e apartamentos.',
 'Agora a parte do dia a dia: cadastro, check-in, check-out e contas. Bora!',
 '<p class="lead">Aqui estão as rotinas do hóspede <strong>dentro da pousada</strong>: do <strong>cadastro</strong> antes da chegada até o <strong>check-out</strong>.</p>
<div class="dica"><strong>Web check-in:</strong> enviamos ao hóspede um <strong>link para preencher o cadastro</strong> antes de chegar (em nome do responsável pela reserva – é obrigatório). Depois, é só <strong>importar o cadastro web</strong> para o apartamento e o check-in fica muito mais rápido.</div>
<div class="dica"><strong>PEND (pendência):</strong> quando acontece algum <strong>problema ou erro em uma reserva</strong>, ela é colocada em <strong>pendência</strong>. Depois, o <strong>setor responsável</strong> analisa e resolve.</div>
<div class="dica"><strong>Conta especial:</strong> normalmente usada no <strong>fechamento de caixa</strong>.</div>'),

(9, 9, 'foco-reservas-online', 'Foco – Reservas online e tarifário',
 'Reservas pelo Foco e alteração de tarifas.',
 'Último sistema! No Foco cuidamos das reservas online e das tarifas. Presta atenção nos detalhes!',
 '<p class="lead">O <strong>Foco</strong> é a plataforma onde gerenciamos as <strong>reservas online</strong>, os <strong>orçamentos</strong> e o <strong>tarifário</strong> – os valores das diárias de cada tipo de apartamento.</p>
<ul class="check">
  <li class="ok">E-mail para colocar nos orçamentos do Foco: <strong>orcamentosenviados@pousadajovimar.com.br</strong></li>
  <li class="ok">O link do orçamento <strong>vale por até 2 horas</strong></li>
  <li class="ok">Pagamento no cartão: o hóspede cadastra o cartão pelo link e <strong>avisa o atendente</strong>, que faz a <strong>cobrança manual</strong> na plataforma</li>
</ul>
<div class="dica"><strong>Cuidado:</strong> alterações no tarifário mudam os preços que os clientes veem. Confira tudo antes de salvar e, na dúvida, chame a liderança.</div>'),

(10, 10, 'mensagens-automaticas', 'Mensagens aos hóspedes',
 'Mensagens oficiais para copiar e colar no WhatsApp.',
 'Facilita a vida, né? São as nossas mensagens oficiais, prontinhas. Só preencher o nome e copiar.',
 '<p class="lead">Para manter o <strong>padrão de comunicação</strong> da Jovimar, usamos mensagens prontas no WhatsApp. Elas já têm os emojis da casa e as informações importantes em <strong>negrito</strong> (no WhatsApp, o texto entre *asteriscos* fica em negrito).</p>
<ol class="passos">
  <li>Abra a página <a href="mensagens.html"><strong>Mensagens prontas</strong></a>.</li>
  <li>Use a <strong>busca</strong> ou as <strong>categorias</strong> para achar a mensagem certa.</li>
  <li>Digite o <strong>nome do hóspede</strong> e o <strong>seu nome</strong> no topo – eles entram automaticamente nas mensagens.</li>
  <li>Troque o que estiver entre <strong>[colchetes]</strong> (datas, valores, códigos).</li>
  <li>Clique em <strong>Copiar mensagem</strong> e cole no WhatsApp.</li>
</ol>
<p><a class="btn btn-sec" href="mensagens.html">Abrir mensagens prontas</a></p>');

-- -------------------------------------------------------------
--  VÍDEOS E DOCUMENTOS
--  arquivo  = arquivo dentro de static/   |   drive_id = código do Google Drive
-- -------------------------------------------------------------
INSERT INTO midias (etapa_id, ordem, tipo, titulo, descricao, arquivo, duracao, drive_id) VALUES
(1, 1, 'video', 'Vídeo de integração Jovimar', 'Nossa história, código de conduta, segurança, eventos e o Pocotó.', 'videos/integracao-jovimar.mp4', 255, NULL),

(4, 1, 'documento', 'POP da Recepção (documento oficial)', 'Baixe o documento original em Word.', 'docs/POP-recepcao.docx', NULL, NULL),

(7, 1, 'video', 'Criar reservas no Techotel', 'Como lançar uma nova reserva no sistema.', 'videos/criar-reservas.mp4', 150, NULL),
(7, 2, 'video', 'Enviar a confirmação de reserva ao hóspede', 'Como mandar a confirmação para o hóspede.', 'videos/enviar-confirmacao-reserva.mp4', 38, NULL),
(7, 3, 'video', 'Walk-in', 'Entrada de hóspedes sem reserva, direto no balcão.', 'videos/walk-in.mp4', 65, NULL),
(7, 4, 'video', 'Cancelamento de reserva', 'Como cancelar uma reserva corretamente.', 'videos/cancelamento-reserva.mp4', 34, NULL),
(7, 5, 'video', 'Previsão de ocupação', 'Como gerar o relatório de previsão de ocupação.', 'videos/previsao-ocupacao.mp4', 25, NULL),

(8, 1, 'video', 'Enviar link para cadastro do hóspede', 'O hóspede preenche o próprio cadastro antes de chegar.', 'videos/enviar-link-cadastro.mp4', 44, NULL),
(8, 2, 'video', 'Importar o cadastro web para o apartamento', 'Como trazer o cadastro preenchido pelo hóspede para a hospedagem.', 'videos/importar-cadastro-web.mp4', 26, NULL),
(8, 3, 'video', 'Check-in e check-out', 'O passo a passo de entrada e saída no sistema.', 'videos/check-in-check-out.mp4', 79, NULL),
(8, 4, 'video', 'Conta especial', 'Usada normalmente no fechamento de caixa.', 'videos/conta-especial.mp4', 59, NULL),
(8, 5, 'video', 'PEND – reserva em pendência', 'Quando há algum problema na reserva, ela é colocada em pendência para o setor responsável analisar e resolver.', 'videos/pend.mp4', 73, NULL),
(8, 6, 'video', 'Interditar UH (apartamento)', 'Como bloquear um apartamento no mapa.', 'videos/interditar-uh.mp4', 60, NULL),

(9, 1, 'video', 'Reserva manual no Foco', 'Como lançar uma reserva manualmente no Foco.', 'videos/foco-reserva-manual.mp4', 169, NULL),
(9, 2, 'video', 'Confirmação de reserva no Foco', 'Como confirmar uma reserva recebida pelo Foco.', 'videos/foco-confirmacao-reserva.mp4', 72, NULL),
(9, 3, 'video', 'Alterar tarifário', 'Como alterar os valores das diárias.', 'videos/foco-alterar-tarifario.mp4', 198, NULL);

-- -------------------------------------------------------------
--  MENSAGENS PRONTAS (WhatsApp) – aqui SIM vão os emojis
--  {nome} = nome do hóspede   {atendente} = seu nome
--  *texto* = negrito no WhatsApp   [texto] = preencher na hora
-- -------------------------------------------------------------
INSERT INTO mensagens (ordem, categoria, titulo, quando, texto) VALUES

-- ===== INÍCIO DO ATENDIMENTO =====
(1, 'Início do atendimento', 'Saudação após demora', 'Primeira resposta do dia, quando a conversa ficou sem retorno.',
'Bom dia, {nome}! Tudo bem?

Sou {atendente}, da *Pousada Jovimar*, e darei continuidade ao seu atendimento. Será um prazer ajudar! 🤠✨

Peço desculpas pela demora no retorno. Nosso setor encerrou o expediente ontem às *18h* e, hoje pela manhã, tivemos uma *instabilidade no sistema*, o que atrasou nossos atendimentos.

Fico à disposição para esclarecer qualquer dúvida e ajudar com a sua reserva. 🤠🙏

*Sinta-se bem, sinta-se em paz.*
Equipe Jovimar'),

(2, 'Início do atendimento', 'Perguntas do primeiro atendimento', 'Para coletar os dados e montar o orçamento.',
'Para oferecer o melhor atendimento e preparar um *orçamento personalizado* para a sua família, preciso confirmar algumas informações:

📅 *Período da hospedagem:* qual a data de entrada (check-in) e de saída (check-out)?

👨‍👩‍👧‍👦 *Número de hóspedes:* quantas pessoas serão ao todo?

👶 *Crianças:* se houver, qual a idade de cada uma?

🐾 *Pets:* vão trazer algum animalzinho? Se sim, quantos e de que porte?

🍽️ *Refeições:* desejam incluir almoço e jantar durante a hospedagem?

*Nome completo* de quem está solicitando o orçamento.

Com essas informações, preparo uma *proposta especial* com a melhor opção de hospedagem na Pousada Jovimar!'),

(3, 'Início do atendimento', 'Dados para cotação (versão curta)', 'Alternativa mais direta para pedir os dados do orçamento.',
'Bom dia, {nome}! Tudo bem? Meu nome é {atendente}, sou do setor de reservas da *Pousada Jovimar* e estou aqui para tirar suas dúvidas e dar continuidade ao seu atendimento. 🤠🙏🏼

Para receber o orçamento, por favor, informe: 🤠

👤 *Nome e sobrenome*

📆 *Data de entrada*

📆 *Data de saída*

👨‍👩‍👦 *Número de pessoas* (se houver crianças, informe a idade)

🦮 *Pet:* vai trazer? Se sim, qual o porte?

🍽️ *Refeições:* deseja incluir almoço ou jantar?

Poderia informar também um *e-mail* e um *telefone* para o cadastro do orçamento? 🤠'),

(4, 'Início do atendimento', 'Aviso: mensagens editadas', 'Enviar em outra mensagem, logo depois da mensagem inicial.',
'Uma informação importante antes de começarmos:

Nossa plataforma de atendimento *não recebe mensagens editadas* no WhatsApp. Se você editar alguma mensagem, pedimos a gentileza de *reenviá-la já corrigida*.'),

(5, 'Início do atendimento', 'Hóspede impaciente', 'Quando o cliente reclama da espera.',
'Pedimos desculpas pela demora! As mensagens acabaram se acumulando e estamos fazendo o possível para atender a todos da melhor forma. Peço, por gentileza, *só um minutinho* para preparar a sua cotação. 🤠'),

(6, 'Início do atendimento', 'Desculpas pela demora (sistema fora)', 'Quando o sistema ficou fora do ar.',
'Pedimos desculpas pela demora! Nosso *sistema ficou fora do ar* e as mensagens acabaram se acumulando.'),

(7, 'Início do atendimento', 'Cotação sem data', 'Quando pedem preço sem informar as datas.',
'Boa tarde, {nome}! Tudo bem?

Para enviarmos um orçamento, precisamos das *datas de entrada e saída*, pois nossos *preços variam de acordo com a data*.

Como referência: nos *fins de semana*, a tarifa costuma ser de *R$ 200,00 por pessoa, por dia*, em acomodação dupla (dependendo da data, pode haver promoções – consulte-nos). De *domingo a quinta-feira*, temos uma tabela promocional de *R$ 125,00 por pessoa, por dia*.

Nos períodos de *férias*, os preços são diferenciados.'),

(8, 'Início do atendimento', 'Resposta no Instagram (direta)', 'Para levar o cliente do Instagram para o WhatsApp.',
'Ficaremos felizes em receber você na Pousada! Pode nos chamar no *WhatsApp*? Por lá conseguimos apresentar melhor a estrutura da Pousada Jovimar e preparar o seu orçamento. É só clicar no link e nos chamar:
https://api.whatsapp.com/send?1=pt_BR&phone=5512996314234'),

(9, 'Início do atendimento', 'Resposta no Instagram (comentário)', 'Quando a pessoa comentou em uma publicação.',
'Olá, tudo bem? 🤠

Vimos que você comentou em nossa publicação! 🤗

Gostaria de receber mais informações sobre a abençoada cidade de *Aparecida* e a indicação de um lugar excelente para se hospedar?

É só clicar no link e nos chamar – estamos à disposição! 🤠🤠
https://api.whatsapp.com/send?1=pt_BR&phone=5512996314234

*Setor de Reservas – Pousada Jovimar*'),

-- ===== ORÇAMENTO E RESERVA =====
(10, 'Orçamento e reserva', 'Categorias de apartamento', 'Para apresentar as opções de quarto.',
'Atualmente trabalhamos com *três categorias* de apartamento, todas completas, com *ar-condicionado, frigobar e cama box*, para garantir mais conforto durante a sua estadia.

Conheça as opções:

• *Standard:* ideal para quem busca conforto e praticidade.

• *Superior:* mais comodidade, com *sacada e pia de cozinha*, além de todos os itens de conforto.

• *Master:* apartamentos *mais amplos e modernos*, com sacada e banheiros maiores.

Qual dessas categorias mais lhe interessa? Assim preparamos e enviamos o orçamento de acordo com a sua preferência.'),

(11, 'Orçamento e reserva', 'Lançamento da oferta', 'Depois de receber os dados do cliente.',
'Perfeito! Muito obrigado pelas informações.
Vamos preparar a *melhor oferta* da nossa pousada para o(a) senhor(a). 🤠🙏🏼
Você está muito perto de viver uma *experiência incrível* com a gente! 🎇✨'),

(12, 'Orçamento e reserva', 'Validade do orçamento', 'Enviar logo depois do link do orçamento.',
'O link acima, com o orçamento, é *válido por até 2 horas*, pois nossas *tarifas são dinâmicas*. Após esse prazo, será necessário gerar uma nova cotação.'),

(13, 'Orçamento e reserva', 'Orçamento não é reserva', 'Enviar depois da cotação, explicando como confirmar.',
'⚠️ *Importante:* este é um *orçamento*, e não a confirmação da reserva.

Para confirmar a reserva, é necessário:

✅ Acessar o link enviado acima;

✅ Conferir os dados (datas e políticas);

✅ Efetuar o pagamento via *cartão ou PIX*.

📌 *Observação:*
Se o pagamento for no *cartão de crédito*, depois de cadastrar os dados do cartão, por favor *avise o atendente* para que seja feita a cobrança manual. A mensagem exibida após o cadastro confirma que os dados foram registrados com sucesso.

Assim que o pagamento for confirmado, enviaremos a *confirmação da reserva*.

🍽️ *Incluso na diária:*

🏊🏽 Piscina adulto e infantil

🎠 Parquinho

🚘 Estacionamento

🛜 Internet grátis

☕ Café da manhã

📞 Recepção 24h

Para acrescentar outras refeições (almoço ou jantar), elas precisam estar no campo *“Suplementos”* do orçamento. Se não estiverem, é só nos avisar que incluímos.

🏊 *Importante:* na área da piscina é *terminantemente proibido* o consumo de bebidas que não sejam adquiridas na pousada.

Se tiver qualquer dúvida, é só avisar que *ligamos para você* para um atendimento ainda melhor.'),

(14, 'Orçamento e reserva', 'Orçamento manual (modelo)', 'Quando o orçamento é montado à mão, fora do Foco.',
'Ficamos muito felizes que você tenha incluído a *Pousada Jovimar* na sua cotação!

Segue o orçamento. Caso deseje concluir a reserva, é só nos avisar. Será um prazer receber vocês!

🛏️ *Acomodação:* [quantidade e tipo de apartamento]
👥 *Hóspedes:* [adultos e crianças, com idades]
🗓️ *Período da hospedagem:*
- *Entrada:* [data], a partir das *14h*
- *Saída:* [data], até as *12h*

💰 *Valor total da hospedagem:* R$ [valor]

*Nossa oferta inclui:*
- 🏊 Piscina adulto e infantil
- 🛝 Parquinho
- 🚗 Estacionamento
- 📶 Internet gratuita
- ☕ Café da manhã incluso na diária

Também podemos oferecer experiências como *almoços e jantares* no nosso restaurante.

Ficamos à disposição para esclarecer qualquer dúvida e dar continuidade à sua reserva.

*Sinta-se bem, sinta-se em paz.* 🙏
{atendente} e Equipe Jovimar'),

(15, 'Orçamento e reserva', 'Link do cartão (Foco)', 'Depois de enviar o link para cadastro do cartão.',
'O link acima é para que o(a) senhor(a) *cadastre os dados do cartão*. Assim que finalizar o cadastro, por favor, *avise o atendente* para que possamos efetuar o pagamento manualmente em nossa plataforma.

Pedimos também que informe se deseja pagar *50% do valor* ou o *total parcelado* – e em quantas vezes prefere parcelar.

A mensagem exibida após o cadastro confirma que os dados foram registrados com sucesso.

Ficamos no aguardo e, em caso de dúvidas, estamos à disposição.'),

(16, 'Orçamento e reserva', 'Pedido de desconto', 'Quando o cliente pede um valor menor.',
'Sr(a). {nome},

Agradecemos o seu interesse e entendemos o pedido.
Atualmente, o valor de *R$ [valor atual]* já é a nossa *melhor condição* para essa data.

Se eu conseguir reduzir para *R$ [valor com desconto]*, podemos confirmar a reserva?
Posso verificar com o nosso setor a possibilidade de aplicar esse desconto sobre o tarifário vigente e retorno em breve com a confirmação.

Agradecemos desde já a compreensão e a confiança.'),

(17, 'Orçamento e reserva', 'Sem vagas disponíveis', 'Quando não há apartamento para a data pedida.',
'Bom dia, {nome}!

Ficamos felizes que tenha pensado na *Pousada Jovimar* para a sua estadia em Aparecida-SP. Obrigado por nos incluir na sua cotação.

Infelizmente, *não temos apartamentos disponíveis* para a data solicitada. Existe outra data em que podemos receber você? Se sim, informe a nova data que faremos uma nova pesquisa com o maior prazer. 🤠🙏🏼

Como alternativa, indicamos nossa parceira *Pousada Ribeirinha*: [telefone].'),

(18, 'Orçamento e reserva', 'Indicações de pousadas', 'Quando estamos lotados e o cliente pede indicação.',
'Seguem algumas pousadas que indicamos:

• *Pousada G&F:* (12) 99736-2995
• *Pousada Malbek:* (12) 98892-5665
• *Pousada Ribeirinha:* [telefone]
• *Pousada Barbosa:* (12) 99190-2484 / (12) 3108-2007'),

(19, 'Orçamento e reserva', 'Cliente vai pensar', 'Encerramento quando a pessoa diz que vai pensar. Ajuste a saudação ao horário e ao dia.',
'Tudo bem, {nome}! Vamos aguardar o seu contato. Se tiver qualquer outra dúvida, fique à vontade para perguntar. Esperamos ver você em breve!

Tenha um(a) [bom dia / boa tarde / boa noite] e uma [abençoada semana / abençoado fim de semana]!'),

(20, 'Orçamento e reserva', 'Cotação sem resposta (versão 1)', 'Retomar contato com quem pediu cotação e sumiu.',
'Boa tarde! Tudo bem? Meu nome é {atendente}, sou do setor de reservas da *Pousada Jovimar*.

Vimos que você fez uma cotação conosco recentemente. Visitar Aparecida-SP é uma grande oportunidade de estar no *maior Santuário Mariano do mundo*!

Em nossa pousada temos *acomodações confortáveis e acessíveis*, um delicioso *café da manhã*, piscina, parquinho, *estacionamento dentro da pousada* e restaurante.

Se quiser, posso entrar em contato para conversarmos sobre a sua hospedagem – é só me chamar por aqui, ok?'),

(21, 'Orçamento e reserva', 'Cotação sem resposta (versão 2)', 'Alternativa, oferecendo vídeos dos passeios.',
'Boa tarde, Sr(a). {nome}, como vai?

Sou {atendente}, do setor de reservas da *Pousada Jovimar*. Recentemente o(a) senhor(a) solicitou uma cotação conosco.

Estamos à disposição para qualquer dúvida sobre a pousada, o Santuário e outros pontos turísticos. Inclusive, temos vídeos que mostram:

📍 Bondinho

📍 Museu de Cera

📍 Caminho do Rosário

📍 Trem do Devoto

📍 Roteiros pet friendly

Gostaria de recebê-los para completar o seu roteiro?'),

(22, 'Orçamento e reserva', 'Aguardando disponibilidade', 'Quando o cliente ainda não tem data.',
'Bom dia, {nome}! Tudo bem? Quando tiver uma data em mente para se hospedar, é só nos informar que enviaremos uma cotação. Obrigado e tenha uma ótima semana! 🙏🏻🤠'),

(23, 'Orçamento e reserva', 'Cliente fechou em outro hotel', 'Despedida cordial, deixando a porta aberta.',
'Olá, {nome}, tudo bem?

Me chamo {atendente} e faço parte da equipe de atendimento e da organização de grupos da *Pousada Jovimar*. 🤠🙏🏼

Que pena que desta vez não teremos o prazer de receber você, mas temos certeza de que não faltarão outras oportunidades!

Desejamos uma ótima passagem pela nossa abençoada *Aparecida-SP*. Estamos à disposição para o que precisar.

Um ótimo fim de semana! 🤠

*Sinta-se bem, sinta-se em paz.*
Atenciosamente,
{atendente} e Equipe Jovimar'),

(24, 'Orçamento e reserva', 'Reserva cancelada pelo Booking', 'Quando o cliente cancela pelo Booking.',
'Olá, {nome}! Vimos que você cancelou recentemente a sua reserva pelo *Booking*. Está tudo bem? Precisa de alguma ajuda? Estamos à disposição!

Um abraço e tenha um ótimo dia!'),

(25, 'Orçamento e reserva', 'Promoção (antigos clientes)', 'Contato com quem já falou com a pousada antes.',
'Boa tarde, como vai?

Somos da *Pousada Jovimar*, em Aparecida-SP. Encontramos o seu telefone em nosso cadastro, pois em algum momento você entrou em contato conosco.

Se estiver pensando em visitar Aparecida novamente, estamos à disposição para tirar dúvidas sobre *passeios, pontos turísticos* e, claro, *opções de hospedagem*.

Se quiser continuar recebendo nossas informações, é só *responder esta mensagem*. Caso não tenha interesse, este será o nosso último contato. Agradecemos e estamos à disposição! 🙏🏽🤠'),

(26, 'Orçamento e reserva', 'Promoção – resposta positiva', 'Quando a pessoa aceita receber as novidades.',
'Obrigado! Vamos adicionar o seu contato à nossa lista. 🙏🏽🤠'),

-- ===== PAGAMENTO =====
(27, 'Pagamento', 'Formas de pagamento', 'Quando perguntam como pagar.',
'Funciona assim:

Você faz um *depósito de 50%* do valor total da reserva e, ao chegar à pousada, acerta os *outros 50%*.

Ou, se preferir, pode *parcelar em até 6x sem juros* no ato da reserva.

Você tem as seguintes opções de pagamento:

✅ Cartão de crédito

✅ Transferência bancária

✅ PIX

*Não trabalhamos com cheques.*'),

(28, 'Pagamento', 'Dados para depósito e PIX', 'Para enviar a chave PIX e as contas.',
'Assim que fizer o pagamento, por gentileza, *envie a foto do comprovante* para confirmarmos com o nosso setor financeiro e inserirmos o crédito na sua reserva.

*Chave PIX (CNPJ):*
✅ BANCO SICREDI
27.965.325/0001-65

*Dados para depósito:*

✅ *BANCO SICREDI*
Associado: VM E JVF LTDA
Cooperativa: 0710 – Conta corrente: 10431-4

✅ *CAIXA ECONÔMICA FEDERAL*
Agência: 1208
Operação: 03
Conta: 247-8
POUSADA JOVIMAR – CNPJ 05.312.943/0001-73

Observação: na Caixa Econômica Federal, o favorecido é *Pousada Jovimar* ou *João Vicente Braga Vieira*; no Sicredi, *VM & JVF LTDA*.

Agradecemos a preferência pela Pousada Jovimar!'),

(29, 'Pagamento', 'Pedir depósito (pré-reserva)', 'Quando a pré-reserva ainda não tem pagamento.',
'Bom dia! Tudo bem, Sr(a). {nome}? Meu nome é {atendente}, sou do setor de reservas da *Pousada Jovimar*.

Verificamos que o(a) senhor(a) tem uma *pré-reserva* conosco, código *[código]*, mas *ainda não identificamos o depósito* de garantia.

A reserva funciona assim:

• Primeiro fazemos uma *pré-reserva*, com uma data limite para o *depósito de 50%*, que confirma a reserva. Os outros 50% são pagos no *check-in*.

• Se precisar da chave PIX ou da conta para depósito, é só me pedir que eu envio.

• Se não houver pagamento antecipado, o sistema *cancela a reserva automaticamente em 24 horas* após o envio desta mensagem.

Estou à disposição para qualquer dúvida. Muito obrigado(a)!'),

(30, 'Pagamento', 'Comprovante recebido', 'Quando o cliente manda o comprovante.',
'Obrigado! Seu pagamento será encaminhado ao nosso *setor financeiro* e, assim que for verificado, será *creditado na sua reserva* – entraremos em contato para avisar. Fique tranquilo(a)!

Tenha uma ótima tarde! 🤠🙏🏼'),

(31, 'Pagamento', 'Depósito confirmado', 'Quando o financeiro confirma o pagamento.',
'Obrigado! Já *identificamos o seu pagamento* referente à reserva!

Se tiver qualquer dúvida sobre a sua estadia, estamos à disposição. Desde já, desejamos que a sua passagem por Aparecida-SP seja repleta de bons momentos! 🤠🙏🏼'),

(32, 'Pagamento', 'Comprovante ainda com o financeiro', 'Quando o cliente cobra a confirmação do pagamento.',
'O comprovante da sua transferência *ainda está com o nosso setor financeiro*.

Sempre que o hóspede nos envia a foto do comprovante, encaminhamos ao financeiro, que funciona de *segunda a sexta-feira, das 8h às 17h*.

Fique tranquilo(a): assim que tivermos o retorno, inserimos o valor na sua reserva e avisamos você. Qualquer dúvida, estamos à disposição. 🤠🙏🏼'),

-- ===== INFORMAÇÕES DA POUSADA =====
(33, 'Informações da pousada', 'Café da manhã', 'Legenda para enviar junto com o vídeo do café.',
'O nosso *café da manhã* é um dos *mais elogiados de Aparecida-SP*!

São várias opções entre pratos quentes e frios: frutas, sucos, ovos mexidos, *bolos caseiros (mais de 10 tipos)*, pães, torradas, leite, iogurte e outros pratos exclusivos da Pousada Jovimar.

E ainda tem algumas *surpresas* que a nossa equipe de cozinha prepara para os hóspedes!'),

(34, 'Informações da pousada', 'Apartamentos', 'Legenda para enviar junto com o vídeo dos quartos.',
'Apartamentos completos, com *ar-condicionado, frigobar, TV e banheiro privativo*.

Fornecemos *roupas de cama, cobertores (edredons) e toalhas de banho*.'),

(35, 'Informações da pousada', 'Apartamentos superiores', 'Legenda para o vídeo dos apartamentos superiores.',
'Os *apartamentos superiores* são *mais amplos* e contam com *varanda*, além de todas as comodidades dos apartamentos standard.

Fornecemos *roupas de cama, cobertores (edredons) e toalhas de banho*.'),

(36, 'Informações da pousada', 'Estrutura da pousada', 'Legenda para o vídeo da estrutura.',
'Nossa pousada tem uma *estrutura completa* para garantir uma hospedagem pra lá de confortável:

☀⛱ Piscina adulto e infantil
• Parquinho
• Estacionamento
• Internet grátis
☕ Café da manhã incluso na diária
• Almoço e jantar (cobrados à parte)'),

(37, 'Informações da pousada', 'Restaurante', 'Quando perguntam sobre refeições.',
'Temos um *restaurante* na pousada que serve *almoço e jantar*, em *self-service ou pratos executivos*, com *comida caseira, tipicamente mineira*!

*Horário do self-service:*
Almoço: das *12h às 14h*
Jantar: das *19h às 21h30*

*Valores:*
Adulto: *R$ 52,00*
Crianças de 0 a 4 anos: *R$ 10,00*
Crianças de 5 a 9 anos: *R$ 20,00*
A partir de 10 anos: valor de adulto

Obs.: *não abrimos para o jantar aos domingos*.

Também temos *pizzas, lanches, porções e bebidas* – os valores estão no nosso cardápio.

Att., Equipe Jovimar'),

(38, 'Informações da pousada', 'Refeições no meio da semana', 'Hospedagem de domingo a quinta.',
'Como a sua hospedagem será no *meio da semana*, as *refeições não estão incluídas* no pacote. Isso porque, durante a semana, nosso restaurante alterna entre *self-service e pratos executivos*.

Por isso, deixamos as refeições como *opcionais*: os hóspedes decidem e acertam diretamente no restaurante durante a estadia.'),

(39, 'Informações da pousada', 'Crianças', 'Tarifa para crianças.',
'Esta é a nossa tarifa para crianças:

De *0 a 4 anos*: *cortesia da casa* :)
De *5 a 9 anos*: pagam apenas *50% do valor*.'),

(40, 'Informações da pousada', 'Pets', 'Regras e valor para pets.',
'Os *pets são bem-vindos* na Pousada Jovimar! Eles podem passear e brincar (sempre sob os cuidados do tutor). No salão de refeições, temos um *espaço dedicado aos pets*, para quem quiser fazer as refeições ao lado do seu animal de estimação.

*Valor:* R$ 35,00 por dia, por pet.'),

(41, 'Informações da pousada', 'Pets (mensagem carinhosa)', 'Versão mais calorosa, antes de enviar os vídeos dos pets.',
'O seu pet, em nossa pousada, é considerado um dos *hóspedes mais queridos*! 💙 Temos um carinho enorme pelos pets que recebemos.

Ele pode ficar *juntinho de você no apartamento*, inclusive na hora das refeições: nos ambientes de refeição há *locais específicos* onde é permitido ficar com o pet, sinalizados com plaquinhas.

A taxa de hospedagem para pets é de *R$ 35,00 por pet, por diária*. 🐾

Vou te enviar alguns vídeos dos nossos hóspedes de quatro patas. Será um prazer receber você e o seu pet!'),

(42, 'Informações da pousada', 'Horários de check-in e check-out', 'Quando perguntam os horários de entrada e saída.',
'*CHECK-IN:* a partir das *14h*.
*CHECK-OUT:* até as *12h*.

Obs.: após o horário de saída, é registrada *automaticamente uma nova diária*. Por isso, é importante consultar a recepção sobre essa possibilidade, pois muitas vezes o apartamento já está reservado para outro hóspede.'),

(43, 'Informações da pousada', 'Pedido para entrar mais cedo', 'Check-in antecipado.',
'A Pousada Jovimar é muito *flexível com os horários*! Se houver disponibilidade, teremos prazer em oferecer o *check-in antecipado*.

Isso depende da demanda e do fluxo de hóspedes do dia. Se o apartamento estiver disponível, você pode adiantar a entrada *sem custo adicional*. Pedimos apenas que *confirme com a recepção* assim que chegar. Estamos sempre à disposição para tornar a sua estadia a mais confortável possível!'),

(44, 'Informações da pousada', 'Pedido para sair mais tarde', 'Check-out tardio.',
'A Pousada Jovimar é muito *flexível com os horários*! Se houver disponibilidade, teremos prazer em oferecer o *check-out tardio*.

Isso depende da demanda e do fluxo de hóspedes do dia. Se o apartamento estiver disponível, você pode prolongar um pouco mais a sua estadia *sem custo adicional*. Pedimos apenas que *confirme com a recepção* durante a sua visita. Estamos sempre à disposição para tornar a sua hospedagem a mais confortável possível!'),

(45, 'Informações da pousada', 'Distância até o Santuário', 'Quando perguntam se é longe do Santuário.',
'Ficamos a apenas *3,5 km do Santuário Nacional* — cerca de *5 minutos de carro*. É bem pertinho!

E tem mais: o *ticket do estacionamento do Santuário vale por 24 horas*. Você pode entrar e sair quantas vezes quiser no mesmo dia pagando *uma única vez*. Economia e praticidade!

Essa pequena distância não atrapalha em nada a sua visita: você tem *mais conforto e tranquilidade* na estadia, com acesso rápido ao Santuário sempre que quiser.'),

(46, 'Informações da pousada', 'Distância até o Santuário (grupos)', 'Para romarias e grupos preocupados com a distância.',
'Entendo perfeitamente a preocupação de vocês em ficar mais perto do Santuário.

Nossa pousada fica a apenas *3,5 km do Santuário*, cerca de *5 minutinhos de carro ou ônibus*. Muitos grupos de romaria que se hospedam conosco usam o próprio ônibus: levam o grupo até o Santuário e depois voltam para buscá-lo – uma opção bem prática e confortável.

Também contamos com uma *van parceira* que faz esse trajeto por *R$ 5,00 por pessoa para levar* e *R$ 5,00 para buscar* (mínimo de 10 pessoas). Esse serviço é opcional e contratado à parte.

A vantagem de se hospedar conosco é justamente oferecer *mais conforto, tranquilidade* e uma estrutura preparada para receber romeiros com todo o carinho. Por estarmos numa área mais tranquila, o descanso costuma ser ainda melhor.

Se precisarem, estou à disposição. Será um prazer receber vocês! 🤠'),

(47, 'Informações da pousada', 'Endereço', 'Endereço completo.',
'*Pousada Jovimar*
Rua Itajubá, 30 – Bairro Itaguaçu
CEP 12570-000 – Aparecida-SP
Telefone: *(12) 3105-3627*

Localização: https://maps.app.goo.gl/qz9TF2USXjTPHpx56'),

(48, 'Informações da pousada', 'Localização (link do mapa)', 'Link do Google Maps.',
'Segue o link da nossa localização:
https://maps.app.goo.gl/qz9TF2USXjTPHpx56'),

(49, 'Informações da pousada', 'Como chegar', 'Quando o hóspede pede orientação, e não o link.',
'Está chegando o dia da sua visita a *Aparecida-SP*!

Estamos felizes que tenha nos escolhido para a sua estadia.

Chegar até nós é muito fácil! Confira:

*Vindo de São Paulo:* pegue a *saída 75* da Rodovia Presidente Dutra, que dá na Avenida Itaguaçu. Entre na primeira à direita e passe por baixo do viaduto. A Pousada Jovimar estará *200 m à frente, do lado esquerdo*.

*Vindo do Rio de Janeiro:* depois do posto da Polícia Rodoviária Federal, pegue a *saída 74* da Rodovia Presidente Dutra. Você verá as *placas da Pousada Jovimar* e chegará facilmente até nós.

Em caso de dúvidas, é só perguntar! Aguardamos a sua chegada!

Um abraço, 🤠🙏🏼
*Pousada Jovimar – Sinta-se bem, sinta-se em paz.*'),

(50, 'Informações da pousada', 'Piquetão (para romarias a cavalo)', 'Aviso sobre o novo espaço dos cavalos.',
'Informamos que o espaço anteriormente conhecido como *“Piquetão”* foi desativado em 2025. A partir de 2026, essa área passa a ser destinada ao *estacionamento da pousada* e ao *embarque e desembarque de animais*.

Os cavalos hospedados na pousada passam a ficar em um *novo espaço, ao lado do Bloco Azul*, onde estão os nossos novos piquetes.

Agradecemos a compreensão de todos.'),

(51, 'Informações da pousada', 'Day Use', 'Quando perguntam sobre passar o dia sem se hospedar.',
'*Day Use na Pousada Jovimar*

O valor do Day Use é de *R$ 50,00 por pessoa*, das *7h às 17h*.
✅ Inclui acesso às *áreas comuns, banheiros e piscina*.

☕ *Café da manhã*
- Horário: 7h às 9h
- Valor: R$ 35,00 por pessoa

🍽️ *Almoço (self-service)*
- Horário: 11h30 às 14h
- Valor: R$ 52,00 por pessoa

🌙 *Jantar (self-service)*
- Horário: 18h30 às 21h
- Valor: R$ 52,00 por pessoa

Obs.: café da manhã, almoço e jantar são *cobrados à parte*.

Muito obrigada pela atenção e gentileza! 💚
Qualquer dúvida, estamos à disposição. 🤠
*Sinta-se bem, sinta-se em paz.* 🌿'),

-- ===== ANTES E DEPOIS DA ESTADIA =====
(52, 'Antes e depois da estadia', 'Web check-in', 'Enviar logo depois do link de cadastro.',
'Pedimos, por gentileza, que preencha o link acima: ele é o seu *check-in antecipado*, feito *somente em nome do responsável pela reserva*.

Esse procedimento é *obrigatório* e serve para agilizar o check-in, garantindo uma entrada mais rápida no apartamento e um atendimento ainda melhor.

Muito obrigada pela atenção e gentileza! 💚
Qualquer dúvida, estamos à disposição. 🤠
*Sinta-se bem, sinta-se em paz.* 🌿'),

(53, 'Antes e depois da estadia', 'Chegada se aproximando', 'Alguns dias antes do check-in.',
'Olá, {nome}, tudo bem? Aqui é da *Pousada Jovimar*! Estamos entrando em contato para saber se está *tudo certo para a sua chegada*.

A data já está se aproximando e estamos ansiosos para receber vocês!

Qualquer dúvida, é só nos chamar. Estamos à disposição.

Atenciosamente,
{atendente} e Equipe Jovimar'),

(54, 'Antes e depois da estadia', 'Agradecimento pela hospedagem', 'Depois do check-out.',
'Boa tarde, {nome}! Tudo bem com você?

Esta mensagem é para *agradecer pela sua hospedagem* conosco. Esperamos que tenha feito uma boa viagem de volta para casa.

*Volte sempre!*

Um abraço,
{atendente} e Equipe Jovimar'),

-- ===== CANCELAMENTO E ESTORNO =====
(55, 'Cancelamento e estorno', 'Política de cancelamento', 'Reservas com pagamento antecipado.',
'*Política de cancelamento para reservas com pagamento antecipado*
(conforme Deliberação Normativa n.º 165/95 da EMBRATUR)

1. Cancelamento com *mais de 14 dias* de antecedência do check-in: *estorno de 100%* do valor pago, ou *crédito de 100%* para usar em outra data, em até 12 meses.

2. Cancelamento com *mais de 7 dias* de antecedência: *estorno de 50%* do valor pago, ou *crédito de 50%* para usar em outra data, em até 12 meses.

3. Cancelamento com *menos de 7 dias* do check-in: *não há estorno nem crédito*.

4. Cancelamento com *menos de 24h* ou *no show* (não comparecimento no dia da chegada, sem cancelamento): *não há estorno nem crédito*. O apartamento fica disponível ao hóspede até completar o valor depositado em diárias inteiras (eventual sobra fica retida pela pousada como indenização); depois disso, a reserva é cancelada.

5. Como o nosso tarifário muda conforme a temporada e os feriados, o crédito de 100% ou 50% é *em valor*, e não necessariamente em número de diárias.'),

(56, 'Cancelamento e estorno', 'Crédito na casa', 'Quando o hóspede não pode vir e o valor vira crédito.',
'Olá, {nome}, tudo bem?

Me chamo {atendente} e faço parte da equipe de atendimento e da organização de grupos da *Pousada Jovimar*. Estou aqui para tirar todas as suas dúvidas e dar continuidade ao seu atendimento. 🤠🙏🏼

Que pena que não vai poder vir na data marcada!

O seu *crédito de R$ [valor]* fica em aberto para ser usado *em até 6 meses*. Assim que tiver uma data em mente, é só nos avisar que fazemos o agendamento. Código da reserva: *[código]*.

O prazo conta a partir da data em que seria o seu check-in (*[data do check-in]*) e termina em *[data final]*.

*Obs.:* o valor da nova data segue o *tarifário vigente*. O crédito se refere ao *valor pago*, e não à quantidade de diárias contratada anteriormente.

Qualquer dúvida, estamos à disposição.'),

(57, 'Cancelamento e estorno', 'Estorno no cartão', 'Devolução de pagamento feito no cartão.',
'Sr(a). {nome}, bom dia!

Sentimos muito que não possa vir na data solicitada.

Sobre o estorno: a nossa adquirente tem um prazo de *até 5 dias úteis* para emitir o *comprovante de cancelamento* da compra. Após a emissão, o valor retorna como *crédito na fatura do cartão*, conforme a data de fechamento.

Assim que recebermos o comprovante, encaminharemos ao(à) senhor(a). Depois de recebê-lo, recomendamos entrar em contato com a *administradora do cartão* para confirmar quando o crédito estará disponível.

Sua solicitação já foi encaminhada ao nosso setor financeiro.

Desejamos um ótimo dia!'),

(58, 'Cancelamento e estorno', 'Estorno no PIX', 'Devolução de pagamento feito por PIX.',
'Sr(a). {nome}, bom dia!

Sentimos muito que não possa vir na data solicitada.

Sobre a devolução via *PIX*: a nossa adquirente tem um prazo de *até 5 dias úteis* para nos disponibilizar o *comprovante da transferência*.

Assim que recebermos o comprovante, encaminharemos ao(à) senhor(a) para confirmação da devolução.

Sua solicitação já foi encaminhada ao nosso setor financeiro e estamos acompanhando o processo.

Agradecemos a compreensão e seguimos à disposição!

Desejamos um ótimo dia!'),

(59, 'Cancelamento e estorno', 'Pedido de estorno recebido', 'Confirmação de que o estorno foi encaminhado.',
'Acabei de verificar e já estou encaminhando o *pedido de estorno* ao setor financeiro. Pedimos um prazo de *até 5 dias úteis* para a conclusão.

Agradecemos por ter escolhido a Pousada Jovimar.'),

(60, 'Cancelamento e estorno', 'Pedido de estorno no fim de semana', 'Quando o pedido chega fora do horário do financeiro.',
'Nosso setor financeiro funciona de *segunda a sexta-feira*. O seu pedido *já está com o financeiro* – fique tranquilo(a): assim que for realizado, enviaremos o comprovante.

Um ótimo fim de semana!'),

-- ===== SERVIÇOS E EVENTOS =====
(61, 'Serviços e eventos', 'Passeio de balsa', 'Valores do passeio de balsa e da van.',
'💲 *Valores do passeio de balsa:*

Adultos: *R$ 38,00*
Idosos (acima de 60 anos): *R$ 23,00*
Crianças (de 6 a 12 anos): *R$ 23,00*

🚐 Também oferecemos *serviço de van (15 lugares)*, com *traslado de ida e volta* entre hotéis ou o centro da cidade e o local de embarque.

🎟️ *Pacote van + passeio de balsa:* [valor]'),

(62, 'Serviços e eventos', 'Batismo', 'Quando o cliente vem para um batizado.',
'Bom dia, {nome}! Somos do setor de reservas da *Pousada Jovimar*. Em nosso site estão todas as informações necessárias para a realização de *batismo em Aparecida-SP*.

É só acessar:
https://pousadajovimar.com.br/conteudo/saiba-como-batizar-o-seu-filho-no-santuario-nacional/9247

Contamos também com uma *estrutura completa para a confraternização* do batismo (almoço, jantar ou café), tornando esse momento em família ainda mais especial.'),

(63, 'Serviços e eventos', 'Bolos', 'Encomenda de bolos.',
'*Bolo quadrado com cobertura e recheio*
(não fazemos dois tipos de recheio no mesmo bolo)

• Pequeno: *R$ 80,00*
• Médio: *R$ 100,00*
• Grande: *R$ 140,00*

*Recheios:* coco, chocolate ou doce de leite.
*Cobertura:* chantilly ou chocolate.

------

*Bolo redondo com calda/cobertura*
(forma com furo no centro, sem recheio – não é bolo vulcão)

• Pequeno: *R$ 20,00*
• Médio: *R$ 35,00*
• Grande: *R$ 50,00*

*Coberturas:* coco, chocolate ou doce de leite.'),

(64, 'Serviços e eventos', 'Decoração do quarto', 'Pedido para enfeitar o quarto (aniversário, lua de mel...).',
'Nós, da *Pousada Jovimar*, ficamos muito felizes em fazer parte de um momento tão especial para vocês! 💖

Trabalhamos com um *pacote personalizado*, que inclui:

- *Pétalas de rosas* sobre a cama (vermelhas ou brancas, como preferir);
- *Buquê de flores*;
- *Cesta de chocolates*;
- Um *vinho* seco ou suave (qual você prefere?).

Se tiver interesse em fechar esse pacote, é só nos avisar! Enviaremos o orçamento com todos os valores em *até 1 dia útil*.

Será um prazer tornar esse dia ainda mais inesquecível!
Equipe Jovimar'),

(65, 'Serviços e eventos', 'Festa de São João e Tradições Tropeiras', 'Divulgação da festa junina (atualize datas e valores a cada ano).',
'🎉🌽 *Festa de São João & Festival Tradições Tropeiras* 🌽🎉
Vem aí uma das festas mais esperadas do ano!

📅 *Datas:* [datas]
⚠️ *[dia]:* ESGOTADO (sem vagas para hospedagem)
✅ *[dia]:* ainda temos disponibilidade

Nossa festa também é *aberta ao público*!

💰 *Valores:*
• Entrada: R$ [valor]
• Estacionamento: R$ [valor]

🎯 *Promoção especial:* ✅ [dia]: chegando entre [horário], a entrada sai por apenas *R$ [valor]*.

✨ *Entrada gratuita para hóspedes da pousada.*

Durante o evento teremos:
🎶 Shows com bandas da região
🍰 Barracas de doces e comidas típicas
🍢 Comidas no estilo quermesse (pagas à parte)
🍻 Bebidas e muitas delícias juninas

🔥 Quer ver como é a nossa festa? Confira a do ano passado:
https://www.instagram.com/reel/DLFUSAbsx9g/

Uma festa preparada com muito carinho, celebrando as tradições tropeiras e o clima de São João.

Esperamos vocês para viver momentos especiais com a gente! 🎶✨');

-- -------------------------------------------------------------
--  PERGUNTAS DE CHECAGEM (uma por etapa)
-- -------------------------------------------------------------
INSERT INTO perguntas (etapa_id, ordem, pergunta, opcao_a, opcao_b, opcao_c, opcao_d, correta, explicacao) VALUES
(1, 1, 'Qual é o horário do café da manhã na Pousada Jovimar?',
 'Das 6h às 8h', 'Das 7h às 9h', 'Das 8h às 11h', 'O dia todo', 'b',
 'O café da manhã é servido das 7h às 9h.'),
(2, 1, 'Qual destas atitudes é uma conduta inaceitável?',
 'Pedir ajuda a um colega', 'Compartilhar senhas ou contas do sistema',
 'Registrar uma ocorrência', 'Indicar o restaurante da pousada', 'b',
 'O uso não autorizado ou o compartilhamento de senhas e contas é uma conduta inaceitável.'),
(3, 1, 'Hoje é quinta-feira. Qual uniforme você deve usar?',
 'Uniforme antigo', 'Roupa livre', 'Uniforme novo (verde-claro)', 'Qualquer um dos dois', 'c',
 'De quinta a domingo e nos feriados usamos o uniforme novo (verde-claro).'),
(4, 1, 'O hóspede está vindo à pousada pela primeira vez. O que fazer?',
 'Imprimir a ficha que já está no sistema', 'Pedir que preencha a ficha manual – uma por quarto',
 'Não precisa de ficha', 'Uma ficha para cada hóspede', 'b',
 'Na primeira vez, o hóspede preenche a ficha manual (uma por quarto) e o cadastro é feito depois.'),
(5, 1, 'Você enviou o orçamento pelo WhatsApp. Por quanto tempo o link é válido?',
 'Até 2 horas', 'Até 24 horas', 'Uma semana', 'Não tem validade', 'a',
 'O link vale por até 2 horas, porque as nossas tarifas são dinâmicas.'),
(6, 1, 'O hóspede cancela a reserva 20 dias antes do check-in. O que acontece?',
 'Não há estorno', 'Estorno de 50%', 'Estorno de 100% ou crédito de 100% para usar em até 12 meses', 'Só crédito de 50%', 'c',
 'Com mais de 14 dias de antecedência, há estorno de 100% ou crédito de 100% em até 12 meses.'),
(7, 1, 'Para que serve o Walk-in no Techotel?',
 'Para cancelar reservas', 'Para dar entrada em hóspedes sem reserva, direto no balcão',
 'Para alterar o tarifário', 'Para fechar o caixa', 'b',
 'O walk-in é usado para efetuar entradas de hóspedes sem reserva, diretamente no balcão.'),
(8, 1, 'Uma reserva apresentou um erro que você não consegue resolver. O que fazer no Techotel?',
 'Apagar a reserva', 'Colocar a reserva em pendência (PEND) para o setor responsável analisar',
 'Ignorar o problema', 'Fazer uma nova reserva igual', 'b',
 'Reservas com problema vão para pendência (PEND), e o setor responsável analisa e resolve.'),
(9, 1, 'O cliente cadastrou o cartão pelo link do Foco. E agora?',
 'A reserva já está paga automaticamente', 'Ele avisa o atendente, que faz a cobrança manual na plataforma',
 'O cliente precisa vir à pousada pagar', 'Enviamos um boleto', 'b',
 'Depois do cadastro do cartão, o cliente avisa o atendente e a cobrança é feita manualmente.'),
(10, 1, 'No WhatsApp, como deixar uma palavra em negrito?',
 'Entre asteriscos: *palavra*', 'Entre aspas: "palavra"', 'Em LETRAS MAIÚSCULAS', 'Entre parênteses: (palavra)', 'a',
 'No WhatsApp, o texto entre asteriscos aparece em negrito.');

-- -------------------------------------------------------------
--  AVALIAÇÃO FINAL (10 questões gerais)
-- -------------------------------------------------------------
INSERT INTO perguntas (etapa_id, ordem, pergunta, opcao_a, opcao_b, opcao_c, opcao_d, correta, explicacao) VALUES
(NULL, 1, 'Em um feriado que cai numa terça-feira, qual uniforme usar?',
 'Uniforme antigo, porque é terça', 'Roupa livre', 'Uniforme novo (verde-claro)', 'Tanto faz', 'c',
 'Feriados seguem a regra do fim de semana: uniforme novo (verde-claro).'),
(NULL, 2, 'Qual combinação de roupa está dentro do padrão da recepção?',
 'Legging preta e rasteirinha', 'Jeans azul-escuro e calçado fechado',
 'Calça bege e papete', 'Bermuda acima do joelho e tênis', 'b',
 'Padrão: calça jeans escura (ou bermuda abaixo do joelho) e calçado fechado.'),
(NULL, 3, 'No check-in, de quem devemos pedir o documento para cópia?',
 'Só do responsável pela reserva', 'Só de quem nunca se hospedou',
 'De todos os hóspedes, sempre', 'De ninguém, se já tiver cadastro', 'c',
 'É padrão da casa: documento de todos os hóspedes, tendo ou não cadastro.'),
(NULL, 4, 'Segundo o POP, o que vem logo depois de fazer as cópias dos documentos?',
 'Entregar a chave', 'Fazer a cobrança pendente da reserva', 'Mostrar o restaurante', 'Imprimir a ficha', 'b',
 'Cópias feitas, é hora da cobrança pendente da reserva.'),
(NULL, 5, 'O que o hóspede precisa fazer para ligar a energia do quarto?',
 'Ligar o disjuntor no corredor', 'Pedir na recepção', 'Colocar a chave no interruptor', 'Nada, a energia fica sempre ligada', 'c',
 'Ao entrar no quarto, ele deve colocar a chave dentro do interruptor.'),
(NULL, 6, 'Quais são os horários de check-in e check-out?',
 'Check-in às 12h e check-out às 14h', 'Check-in a partir das 14h e check-out até as 12h',
 'Check-in às 10h e check-out às 10h', 'Não há horário definido', 'b',
 'Check-in a partir das 14h e check-out até as 12h.'),
(NULL, 7, 'Uma família vem com uma criança de 3 anos. Quanto ela paga na hospedagem?',
 'Valor integral', '50% do valor', 'Nada – é cortesia', '25% do valor', 'c',
 'Crianças de 0 a 4 anos ficam por cortesia; de 5 a 9 anos pagam 50%.'),
(NULL, 8, 'Qual é a taxa de hospedagem para pets?',
 'Não há taxa', 'R$ 35,00 por pet, por diária', 'R$ 35,00 por toda a estadia', 'R$ 100,00 por pet', 'b',
 'A taxa é de R$ 35,00 por pet, por diária.'),
(NULL, 9, 'Um hóspede chega sem reserva no balcão. Qual função do Techotel usar?',
 'Cancelamento de reserva', 'Walk-in', 'Previsão de ocupação', 'Interditar UH', 'b',
 'Walk-in é a entrada de hóspedes sem reserva, direto no balcão.'),
(NULL, 10, 'O cliente recebeu o orçamento. A reserva já está garantida?',
 'Sim, o orçamento já é a reserva', 'Não: ele precisa acessar o link, conferir os dados e efetuar o pagamento',
 'Sim, se ele responder “ok”', 'Só se ele ligar para a pousada', 'b',
 'Orçamento não é reserva: ela só é confirmada após o pagamento.');
