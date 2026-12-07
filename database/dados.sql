-- =============================================================
--  Conteúdo do treinamento – edite aqui e rode:  python build.py
--  Dica: dentro de textos, um apóstrofo se escreve com dois: ''
-- =============================================================

-- -------------------------------------------------------------
--  INFORMAÇÕES GERAIS  (confira endereço!)
-- -------------------------------------------------------------
INSERT INTO info (chave, valor) VALUES
('nome',          'Pousada Jovimar'),
('cidade',        'Aparecida – SP'),
('endereco',      'Rua Itajubá, 30 – Aparecida/SP'),
('drive_pasta',   'https://drive.google.com/drive/folders/1QJ66r_lx3FDN3iMIMbajfcTKKsazQOv4'),
('instagram_reel','https://www.instagram.com/reel/DcbZU0SOSwo/');

-- -------------------------------------------------------------
--  FOTOS  (arquivos em static/fotos/)
-- -------------------------------------------------------------
INSERT INTO fotos (ordem, arquivo, legenda, icone) VALUES
( 1, 'vista-aerea.jpg',   'Vista aérea da pousada',   '🏡'),
( 2, 'piscina.jpg',       'Piscinas',                 '🏊'),
( 3, 'apartamentos.jpg',  'Blocos de apartamentos',   '🛏️'),
( 4, 'jardins.jpg',       'Nossas ruas e jardins',    '🌴'),
( 5, 'parquinho.jpg',     'Parquinho infantil',       '🛝'),
( 6, 'recepcao.jpg',      'Recepção',                 '🛎️'),
( 7, 'cafe-da-manha.jpg', 'Café da manhã completo',   '☕'),
( 8, 'pet-friendly.jpg',  'Pet friendly',             '🐾'),
( 9, 'natureza.jpg',      'Natureza & animais',       '🦚'),
(10, 'festa-junina.jpg',  'Festa de São João',        '🎉'),
(11, '20-anos.jpg',       'Eventos e tradição tropeira','🤠'),
(12, 'noite.jpg',         'A Jovimar à noite',        '🌙');

-- -------------------------------------------------------------
--  ETAPAS
-- -------------------------------------------------------------
INSERT INTO etapas (id, ordem, slug, icone, titulo, resumo, fala_pocoto, conteudo_html) VALUES

(1, 1, 'bem-vindo', '🏡', 'Bem-vindo(a) à Família Jovimar',
 'Vídeo de integração, nossa estrutura e tudo o que oferecemos.',
 'Ôôô, seja bem-vindo(a)! Eu sou o Pocotó, o mascote da Jovimar! Dá o play no vídeo de integração e vem conhecer a nossa casa! 🐴💚',
 '<p class="lead">A <strong>Pousada Jovimar</strong> fica em <strong>Aparecida – SP</strong> e recebe romeiros, famílias e grupos em busca de <strong>fé, descanso e lazer</strong>. Nossa história tem raízes na <strong>tradição tropeira</strong> – e isso aparece em tudo: no Pocotó, nas nossas festas e no jeito acolhedor de receber. E a recepção é o <strong>primeiro sorriso</strong> que o hóspede encontra! 😊</p>

<h3>O que oferecemos</h3>
<div class="grid-icones">
  <div class="mini-card"><span>🏊</span><strong>Piscinas</strong><small>adulto e infantil</small></div>
  <div class="mini-card"><span>☕</span><strong>Café da manhã</strong><small>das 7h às 9h</small></div>
  <div class="mini-card"><span>🍕</span><strong>Restaurante</strong><small>almoço, lanches, pizzas e drinks</small></div>
  <div class="mini-card"><span>🛝</span><strong>Parquinho</strong><small>diversão para as crianças</small></div>
  <div class="mini-card"><span>🐾</span><strong>Pet friendly</strong><small>seu pet também é bem-vindo</small></div>
  <div class="mini-card"><span>🦚</span><strong>Natureza & animais</strong><small>muito verde e bichos soltos</small></div>
  <div class="mini-card"><span>🎉</span><strong>Eventos</strong><small>Festa de São João, Natal e mais</small></div>
  <div class="mini-card"><span>🛡️</span><strong>Segurança</strong><small>câmeras e brigadistas</small></div>
</div>

<div class="dica"><strong>🍽️ Atenção:</strong> nosso restaurante <strong>não funciona no domingo à noite</strong>. Só nesse momento indicamos restaurantes fora da pousada. Nos outros horários, <strong>sempre ofereça o nosso restaurante</strong>!</div>

<div class="dica"><strong>💡 Lembre-se:</strong> você é a vitrine da pousada. O jeito que o hóspede é recebido define a lembrança que ele leva para casa.</div>'),

(2, 2, 'conduta-e-seguranca', '🛡️', 'Código de conduta e segurança',
 'O que não fazemos de jeito nenhum e como cuidamos de todos.',
 'Agora é papo sério, hein! Confiança e segurança são a base de tudo aqui na Jovimar. 🛡️',
 '<h3>🚫 Condutas inaceitáveis</h3>
<ol class="passos passos-alerta">
  <li>Uso de <strong>violência</strong>.</li>
  <li><strong>Roubo ou uso incorreto</strong> de qualquer bem de propriedade da Pousada Jovimar.</li>
  <li><strong>Divulgação de informações</strong> pessoais, confidenciais ou de direito exclusivo; <strong>interrupção não profissional</strong> no local de trabalho.</li>
  <li><strong>Falsificação de registros</strong>, incluindo informações de trabalho, registros de entradas e saídas, relatórios de despesas etc.</li>
  <li><strong>Dormir</strong> no trabalho.</li>
  <li>Uso não autorizado ou <strong>compartilhamento de senhas ou contas</strong>.</li>
  <li>Agir de modo inadequado enquanto <strong>representa a Pousada Jovimar</strong> em qualquer evento social ou <strong>rede social</strong>.</li>
</ol>
<div class="dica"><strong>📘 O Código de Conduta completo fica na recepção.</strong> Leia com atenção e tire suas dúvidas com a liderança.</div>

<h3>🛡️ Para a segurança de todos, temos na pousada</h3>
<div class="grid-icones">
  <div class="mini-card"><span>🧯</span><strong>Extintores</strong><small>em todos os blocos de apartamentos, áreas comuns e cozinhas</small></div>
  <div class="mini-card"><span>📹</span><strong>+ de 32 câmeras</strong><small>espalhadas por toda a pousada</small></div>
  <div class="mini-card"><span>🚒</span><strong>Brigadistas</strong><small>equipe treinada para emergências</small></div>
  <div class="mini-card"><span>🩹</span><strong>Primeiros socorros</strong><small>kit disponível</small></div>
</div>'),

(3, 3, 'apresentacao-pessoal', '👕', 'Apresentação pessoal',
 'Regulamento interno: cabelos, uniformes, calças e calçados.',
 'Cuidar da aparência também é cuidar do hóspede! Olha só o nosso regulamento – e confere qual uniforme é o de hoje! 🤠',
 '<div class="comunicado">
  <div class="comunicado-topo">📢 COMUNICADO – RECEPÇÃO | REGULAMENTO INTERNO</div>
  <p>Equipe! 💚🤠</p>
  <p>Reforçamos algumas orientações importantes do nosso <strong>regulamento interno</strong>, que devem ser seguidas por <strong>todos da equipe da recepção</strong>.</p>
</div>

<div id="uniforme-hoje" class="uniforme-hoje"></div>

<div class="regras">
  <div class="regra">
    <div class="regra-num">1</div>
    <div>
      <h3>💇 Cabelos</h3>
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
      <h3>👕 Uniformes – escala de utilização</h3>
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
      <h3>👖 Calças e bermudas</h3>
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
      <h3>👟 Calçados</h3>
      <p>O uso de <strong>calçados fechados é obrigatório</strong>.</p>
      <ul class="check">
        <li class="ok">Sandálias fechadas estão autorizadas</li>
        <li class="nao">Rasteirinhas</li>
        <li class="nao">Papetes abertas</li>
      </ul>
    </div>
  </div>
</div>

<div class="dica">Contamos com a colaboração de todos para que essas orientações sejam respeitadas no dia a dia. <strong>Nosso cuidado com a apresentação pessoal também faz parte da organização e da imagem da Pousada Jovimar.</strong> Obrigado pela atenção, compreensão e comprometimento! 💚🤠</div>'),

(4, 4, 'pop-recepcao', '📋', 'POP da Recepção – Check-in',
 'O passo a passo oficial para receber o hóspede no balcão.',
 'O POP é o nosso manual de bolso! Seguindo esse passo a passo, todo hóspede é recebido do mesmo jeito caprichado. 📋',
 '<p class="lead">O <strong>POP (Procedimento Operacional Padrão)</strong> mostra, passo a passo, como fazemos o <strong>atendimento de check-in</strong>. Siga sempre esta ordem:</p>

<ol class="passos">
  <li><strong>Cumprimente o hóspede</strong> e pergunte <strong>como pode ajudar</strong>.</li>
  <li>Se ele já tiver reserva, pergunte <strong>em nome de quem ela foi feita</strong>.</li>
  <li>Pergunte se é a <strong>primeira vez</strong> dele na pousada ou se <strong>já se hospedou</strong> antes – isso guia os próximos passos.
    <div class="caminhos">
      <div><strong>🔁 Já se hospedou antes</strong>Pegue os dados e <strong>imprima a ficha de cadastro</strong>, que está no sistema <strong>Techside</strong>.</div>
      <div><strong>🆕 Primeira vez</strong>Peça para preencher a <strong>ficha manual</strong> – o cadastro será feito a partir dela depois. <strong>Uma ficha por quarto.</strong></div>
    </div>
  </li>
  <li>Peça o <strong>documento de todos os hóspedes</strong> para cópia – <strong>sempre</strong>, tendo ou não cadastro. É padrão da casa.</li>
  <li>Com as cópias feitas, faça a <strong>cobrança pendente da reserva</strong>.</li>
  <li>Informe:
    <ul class="check">
      <li class="ok">☕ Horário do <strong>café da manhã: das 7h às 9h</strong></li>
      <li class="ok">📶 Senha do <strong>Wi-Fi</strong></li>
      <li class="ok">📱 Número do <strong>WhatsApp</strong> da pousada</li>
    </ul>
  </li>
  <li>Mostre no <strong>mapa da pousada</strong> (em frente à recepção) onde fica o <strong>bloco do apartamento</strong>.</li>
  <li>Avise que, ao entrar no quarto, é preciso <strong>colocar a chave no interruptor</strong> para ligar a energia. 🔑💡</li>
  <li>Apresente o nosso <strong>restaurante</strong>: almoço, lanches, <strong>pizzas e drinks</strong>. (Só indicamos restaurantes de fora no <strong>domingo à noite</strong>, quando o nosso não funciona.)</li>
  <li><strong>Entregue a chave</strong> e diga que, para qualquer dúvida, <strong>a equipe está à disposição</strong>.</li>
</ol>

<div class="dica"><strong>💬 Toque Jovimar:</strong> fique à vontade para conversar com o hóspede! Pergunte se ele conhece os <strong>pontos turísticos</strong> da cidade e, se não conhecer, dê algumas sugestões. Conte também que sempre damos <strong>dicas sobre a cidade no nosso Instagram e Facebook</strong>. 📸</div>'),

(5, 5, 'atendimento-ao-cliente', '🤝', 'Atendimento ao cliente',
 'Como tratar o hóspede – do “bom dia” à solução de problemas.',
 'Aqui é onde a mágica acontece! Hóspede bem tratado sempre volta – e ainda traz a família inteira! 😄',
 '<p class="lead">Na Jovimar, o hóspede é recebido como visita em casa: com <strong>carinho, atenção e respeito</strong>.</p>

<div class="grid-icones">
  <div class="mini-card"><span>😊</span><strong>Cordialidade</strong><small>sorriso, contato visual e “bom dia” sempre</small></div>
  <div class="mini-card"><span>👂</span><strong>Escuta ativa</strong><small>deixe o hóspede terminar de falar</small></div>
  <div class="mini-card"><span>⚡</span><strong>Agilidade</strong><small>resolva ou encaminhe – nunca deixe sem resposta</small></div>
  <div class="mini-card"><span>🗣️</span><strong>Linguagem</strong><small>clara, educada e sem gírias</small></div>
</div>

<h3>Quando o hóspede está insatisfeito</h3>
<ol class="passos">
  <li><strong>Escute com calma</strong>, sem interromper e sem levar para o lado pessoal.</li>
  <li><strong>Demonstre empatia:</strong> “Entendo, sinto muito pelo transtorno.”</li>
  <li><strong>Busque a solução</strong> ou acione o responsável imediatamente.</li>
  <li><strong>Dê retorno</strong> ao hóspede e registre a ocorrência.</li>
</ol>'),

(6, 6, 'techotel-reservas', '📅', 'Techotel – Reservas',
 'Criar, confirmar e cancelar reservas, walk-in e previsão de ocupação.',
 'Hora de ficar craque no Techotel! Assiste aos vídeos na ordem e, se der, pratica junto com um colega. 💻🐴',
 '<p class="lead">O <strong>Techotel</strong> (da <strong>Techside</strong>) é o sistema da recepção. No <strong>mapa</strong> você vê todos os apartamentos e as reservas por dia. Nesta etapa você aprende tudo sobre <strong>reservas</strong>.</p>
<div class="dica"><strong>🚪 Walk-in</strong> é usado para dar entrada em hóspedes <strong>sem reserva</strong>, que chegam <strong>direto no balcão</strong>.</div>
<div class="dica"><strong>💡 Dica do Pocotó:</strong> pause o vídeo e repita o passo no sistema, acompanhado de um colega. Aprender fazendo fixa muito mais!</div>'),

(7, 7, 'techotel-hospedagem', '🔑', 'Techotel – Hospedagem',
 'Cadastro web, check-in e check-out, contas e apartamentos.',
 'Agora a parte do dia a dia: cadastro, check-in, check-out e contas. Bora! 🔑',
 '<p class="lead">Aqui estão as rotinas do hóspede <strong>dentro da pousada</strong>: do <strong>cadastro</strong> antes da chegada até o <strong>check-out</strong>.</p>
<div class="dica"><strong>📲 Cadastro web:</strong> podemos enviar ao hóspede um <strong>link para ele mesmo preencher o cadastro</strong> antes de chegar. Depois, é só <strong>importar o cadastro web</strong> para o apartamento – o check-in fica muito mais rápido!</div>'),

(8, 8, 'foco-reservas-online', '🌐', 'Foco – Reservas online e tarifário',
 'Reservas pelo Foco e alteração de tarifas.',
 'Último sistema! No Foco cuidamos das reservas online e das tarifas. Presta atenção nos detalhes! 🌐',
 '<p class="lead">O <strong>Foco</strong> é a plataforma onde gerenciamos as <strong>reservas online</strong> (motor de reservas) e o <strong>tarifário</strong> – os valores das diárias de cada tipo de apartamento.</p>
<div class="dica"><strong>⚠️ Cuidado:</strong> alterações no tarifário mudam os preços que os clientes veem. Confira tudo antes de salvar e, na dúvida, chame a liderança.</div>'),

(9, 9, 'mensagens-automaticas', '💬', 'Mensagens aos hóspedes',
 'Mensagens prontas para copiar e colar no WhatsApp.',
 'Facilita a vida, né? Mensagens prontinhas, com emoji e negrito! Só preencher o nome e copiar. ✨',
 '<p class="lead">Para manter um <strong>padrão de comunicação</strong> com os hóspedes, usamos mensagens prontas. Elas já vêm com <strong>emojis</strong> e com as informações importantes em <strong>*negrito*</strong> (no WhatsApp, o texto entre asteriscos fica em negrito).</p>
<ol class="passos">
  <li>Abra a página <a href="mensagens.html"><strong>Mensagens prontas</strong></a>.</li>
  <li>Digite o <strong>nome do hóspede</strong> e o <strong>seu nome</strong> no topo – eles entram automaticamente nas mensagens.</li>
  <li>Troque o que estiver entre <strong>[colchetes]</strong> (datas, valores etc.).</li>
  <li>Clique em <strong>📋 Copiar</strong> e cole no WhatsApp.</li>
</ol>
<p><a class="btn btn-sec" href="mensagens.html">💬 Abrir mensagens prontas</a></p>');

-- -------------------------------------------------------------
--  VÍDEOS E DOCUMENTOS
--  arquivo  = arquivo dentro de static/   |   drive_id = código do Google Drive
-- -------------------------------------------------------------
INSERT INTO midias (etapa_id, ordem, tipo, titulo, descricao, arquivo, duracao, drive_id) VALUES
(1, 1, 'video', 'Vídeo de integração Jovimar', 'Nossa história, código de conduta, segurança, eventos e o Pocotó.', 'videos/integracao-jovimar.mp4', 255, NULL),

(4, 1, 'documento', 'POP da Recepção (documento oficial)', 'Baixe o documento original em Word.', 'docs/POP-recepcao.docx', NULL, NULL),

(5, 1, 'documento', 'Tratativa com o cliente', 'Orientações completas de atendimento ao hóspede.', NULL, NULL, NULL),

(6, 1, 'video', 'Criar reservas no Techotel', 'Como lançar uma nova reserva no sistema.', 'videos/criar-reservas.mp4', 150, NULL),
(6, 2, 'video', 'Enviar a confirmação de reserva ao hóspede', 'Como mandar a confirmação para o hóspede.', 'videos/enviar-confirmacao-reserva.mp4', 38, NULL),
(6, 3, 'video', 'Walk-in', 'Entrada de hóspedes sem reserva, direto no balcão.', 'videos/walk-in.mp4', 65, NULL),
(6, 4, 'video', 'Cancelamento de reserva', 'Como cancelar uma reserva corretamente.', 'videos/cancelamento-reserva.mp4', 34, NULL),
(6, 5, 'video', 'Previsão de ocupação', 'Como gerar o relatório de previsão de ocupação.', 'videos/previsao-ocupacao.mp4', 25, NULL),

(7, 1, 'video', 'Enviar link para cadastro do hóspede', 'O hóspede preenche o próprio cadastro antes de chegar.', 'videos/enviar-link-cadastro.mp4', 44, NULL),
(7, 2, 'video', 'Importar o cadastro web para o apartamento', 'Como trazer o cadastro preenchido pelo hóspede para a hospedagem.', 'videos/importar-cadastro-web.mp4', 26, NULL),
(7, 3, 'video', 'Check-in e check-out', 'O passo a passo de entrada e saída no sistema.', 'videos/check-in-check-out.mp4', 79, NULL),
(7, 4, 'video', 'Conta especial', NULL, 'videos/conta-especial.mp4', 59, NULL),
(7, 5, 'video', 'PEND', NULL, 'videos/pend.mp4', 73, NULL),
(7, 6, 'video', 'Interditar UH (apartamento)', 'Como bloquear um apartamento no mapa.', 'videos/interditar-uh.mp4', 60, NULL),

(8, 1, 'video', 'Reserva manual no Foco', 'Como lançar uma reserva manualmente no Foco.', 'videos/foco-reserva-manual.mp4', 169, NULL),
(8, 2, 'video', 'Confirmação de reserva no Foco', 'Como confirmar uma reserva recebida pelo Foco.', 'videos/foco-confirmacao-reserva.mp4', 72, NULL),
(8, 3, 'video', 'Alterar tarifário', 'Como alterar os valores das diárias.', 'videos/foco-alterar-tarifario.mp4', 198, NULL);

-- -------------------------------------------------------------
--  MENSAGENS PRONTAS
--  {nome} = nome do hóspede   {atendente} = seu nome
--  *texto* = negrito no WhatsApp   [texto] = preencher na hora
-- -------------------------------------------------------------
INSERT INTO mensagens (ordem, categoria, icone, titulo, quando, texto) VALUES

(1, 'Reserva', '👋', 'Primeiro contato', 'Quando o cliente chama pela primeira vez.',
'Olá, {nome}! Tudo bem? 😊💚

Seja muito bem-vindo(a) à *Pousada Jovimar*! 🤠
Eu sou {atendente}, da recepção, e vou te ajudar com a sua reserva.

Para eu verificar a disponibilidade, me informe, por favor:
🗓️ *Data de entrada e de saída*
👥 *Quantidade de adultos e crianças* (com a idade das crianças)

Fico no aguardo! 💚'),

(2, 'Reserva', '💰', 'Orçamento', 'Depois de verificar a disponibilidade.',
'{nome}, segue o orçamento da sua estadia na *Pousada Jovimar*: 💚

🗓️ *Entrada:* [dia/mês]
🗓️ *Saída:* [dia/mês]
👥 *Hóspedes:* [quantidade]
🛏️ *Acomodação:* [tipo de apartamento]

💰 *Valor total:* R$ [valor]
☕ *Café da manhã incluso!*

Para garantir sua reserva, é só me avisar que eu envio as formas de pagamento. 😉'),

(3, 'Reserva', '✅', 'Confirmação de reserva', 'Após o pagamento/sinal ser confirmado.',
'Oba, {nome}! Sua reserva está *CONFIRMADA*! 🎉💚

📌 *Resumo da reserva*
🗓️ *Entrada:* [dia/mês]
🗓️ *Saída:* [dia/mês]
🛏️ *Acomodação:* [tipo de apartamento]
👥 *Hóspedes:* [quantidade]

No check-in, lembre-se de trazer o *documento com foto de todos os hóspedes*. 🪪

Qualquer dúvida, estou à disposição. Até breve! 🤠'),

(4, 'Pré-chegada', '📲', 'Link para cadastro', 'Para o hóspede preencher o cadastro antes de chegar.',
'Olá, {nome}! 😊

Para deixar o seu *check-in mais rápido*, preencha o seu cadastro pelo link abaixo: 📝
👉 [link do cadastro]

É rapidinho! Assim, quando chegar, é só pegar a chave e aproveitar. 🔑💚'),

(5, 'Pré-chegada', '📍', 'Lembrete da véspera', 'Um dia antes da chegada.',
'Olá, {nome}! 😊

Passando para lembrar que *amanhã* é o dia da sua chegada à *Pousada Jovimar*! 🎉

📍 *Endereço:* Rua Itajubá, 30 – Aparecida/SP
🪪 Traga o *documento com foto de todos os hóspedes*.

Desejamos uma ótima viagem! Estamos te esperando. 💚🤠'),

(6, 'Pré-chegada', '🗺️', 'Localização', 'Quando o hóspede pede o endereço.',
'Claro, {nome}! 😊

📍 *Pousada Jovimar*
*Rua Itajubá, 30 – Aparecida/SP*

🗺️ Localização no mapa: [link do Google Maps]

Qualquer dificuldade no caminho, é só nos chamar! 💚'),

(7, 'Estadia', '🏡', 'Boas-vindas na chegada', 'Logo após o check-in.',
'Seja muito bem-vindo(a), {nome}! 💚🤠

Que alegria ter você com a gente! Algumas informações para aproveitar ao máximo:

☕ *Café da manhã:* das *7h às 9h*
📶 *Wi-Fi:* rede *[nome da rede]* – senha *[senha]*
🔑 Ao entrar no quarto, coloque a *chave no interruptor* para ligar a energia.
🍕 Nosso *restaurante* tem almoço, lanches, *pizzas e drinks*!

Precisando de qualquer coisa, *a equipe está à disposição*. 😊'),

(8, 'Estadia', '🧳', 'Aviso de check-out', 'Na manhã do dia de saída.',
'Bom dia, {nome}! ☀️

Esperamos que a sua estadia esteja sendo maravilhosa! 💚

Lembramos que hoje é o dia do seu *check-out*, até as *[horário]*. Quando estiver pronto(a), é só passar na recepção para fecharmos a conta. 🧾

Estamos à disposição! 🤠'),

(9, 'Pós-estadia', '⭐', 'Agradecimento e avaliação', 'Depois do check-out.',
'Olá, {nome}! 💚

Muito obrigado por escolher a *Pousada Jovimar*! 🙏🤠
Foi uma alegria receber você.

Se puder, deixe sua *avaliação* – sua opinião nos ajuda muito a melhorar: ⭐
[link de avaliação]

Siga a gente no *Instagram* e no *Facebook* para dicas da cidade e novidades! 📸
Esperamos te ver de novo em breve. Volte sempre! 😊'),

(10, 'Geral', '🌙', 'Fora do horário', 'Resposta quando não for possível atender na hora.',
'Olá, {nome}! 😊

Recebemos sua mensagem e *responderemos o mais breve possível*.

Agradecemos a paciência e o carinho! 💚🤠
*Pousada Jovimar*');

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
(5, 1, 'Um hóspede chega irritado na recepção. Qual é o primeiro passo?',
 'Explicar que a culpa não é sua', 'Pedir para ele voltar mais tarde',
 'Escutar com calma, sem interromper', 'Chamar a segurança', 'c',
 'Primeiro escutamos com calma e empatia; depois buscamos a solução.'),
(6, 1, 'Para que serve o Walk-in no Techotel?',
 'Para cancelar reservas', 'Para dar entrada em hóspedes sem reserva, direto no balcão',
 'Para alterar o tarifário', 'Para fechar o caixa', 'b',
 'O walk-in é usado para efetuar entradas de hóspedes sem reserva, diretamente no balcão.'),
(7, 1, 'Como deixar o check-in mais rápido antes de o hóspede chegar?',
 'Enviando o link para ele preencher o cadastro web', 'Pedindo para chegar mais cedo',
 'Pulando a cópia dos documentos', 'Fazendo o check-in sem cadastro', 'a',
 'Enviamos o link de cadastro e depois importamos o cadastro web para o apartamento.'),
(8, 1, 'Onde alteramos o tarifário (valores das diárias)?',
 'No Foco', 'No WhatsApp', 'Na ficha manual', 'No mapa da pousada', 'a',
 'O tarifário é alterado no Foco – sempre com atenção redobrada.'),
(9, 1, 'No WhatsApp, como deixar uma palavra em negrito?',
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
(NULL, 3, 'Sobre os cabelos durante o expediente, o correto é:',
 'Manter a parte da frente presa e organizada', 'Sempre soltos', 'Usar boné', 'Não há orientação', 'a',
 'A frente deve ficar presa: coque, trança ou piranha.'),
(NULL, 4, 'No check-in, de quem devemos pedir o documento para cópia?',
 'Só do responsável pela reserva', 'Só de quem nunca se hospedou',
 'De todos os hóspedes, sempre', 'De ninguém, se já tiver cadastro', 'c',
 'É padrão da casa: documento de todos os hóspedes, tendo ou não cadastro.'),
(NULL, 5, 'Segundo o POP, o que vem logo depois de fazer as cópias dos documentos?',
 'Entregar a chave', 'Fazer a cobrança pendente da reserva', 'Mostrar o restaurante', 'Imprimir a ficha', 'b',
 'Cópias feitas, é hora da cobrança pendente da reserva.'),
(NULL, 6, 'O que o hóspede precisa fazer para ligar a energia do quarto?',
 'Ligar o disjuntor no corredor', 'Pedir na recepção', 'Colocar a chave no interruptor', 'Nada, a energia fica sempre ligada', 'c',
 'Ao entrar no quarto, ele deve colocar a chave dentro do interruptor.'),
(NULL, 7, 'Quando indicamos restaurantes fora da pousada?',
 'Sempre que o hóspede perguntar', 'Somente no domingo à noite, quando o nosso não funciona',
 'Nunca', 'No horário do almoço', 'b',
 'Só no domingo à noite. Nos demais horários, oferecemos o nosso restaurante.'),
(NULL, 8, 'Quantas câmeras de segurança a pousada tem, aproximadamente?',
 'Nenhuma', 'Cerca de 5', 'Mais de 32', 'Só uma na recepção', 'c',
 'São mais de 32 câmeras espalhadas por toda a pousada.'),
(NULL, 9, 'Um hóspede chega sem reserva no balcão. Qual função do Techotel usar?',
 'Cancelamento de reserva', 'Walk-in', 'Previsão de ocupação', 'Interditar UH', 'b',
 'Walk-in é a entrada de hóspedes sem reserva, direto no balcão.'),
(NULL, 10, 'Ao entregar a chave, o que devemos dizer ao hóspede?',
 'Que a recepção fecha cedo', 'Que, para qualquer dúvida, a equipe está à disposição',
 'Nada, apenas entregar', 'Que ele deve evitar ligar para a recepção', 'b',
 'Sempre reforçamos: para qualquer dúvida, a equipe está à disposição. 💚');
