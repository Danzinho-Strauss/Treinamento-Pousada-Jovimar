-- =============================================================
--  Conteúdo do treinamento – edite aqui e rode:  python build.py
--  Dica: dentro de textos, um apóstrofo se escreve com dois: ''
-- =============================================================

-- -------------------------------------------------------------
--  INFORMAÇÕES GERAIS  (confira endereço e telefone!)
-- -------------------------------------------------------------
INSERT INTO info (chave, valor) VALUES
('nome',          'Pousada Jovimar'),
('cidade',        'Aparecida – SP'),
('endereco',      'Rua Itajubá, 30 – Aparecida/SP'),
('checkin',       '14h'),
('checkout',      '12h'),
('drive_pasta',   'https://drive.google.com/drive/folders/1QJ66r_lx3FDN3iMIMbajfcTKKsazQOv4'),
('instagram_reel','https://www.instagram.com/reel/DcbZU0SOSwo/');

-- -------------------------------------------------------------
--  FOTOS  (coloque os arquivos em static/fotos/ com estes nomes)
-- -------------------------------------------------------------
INSERT INTO fotos (ordem, arquivo, legenda, icone) VALUES
(1, 'fachada.jpg',   'Nossa fachada',                 '🏡'),
(2, 'piscina.jpg',   'Piscinas externas',             '🏊'),
(3, 'infantil.jpg',  'Piscina infantil',              '🐥'),
(4, 'quarto.jpg',    'Acomodações',                   '🛏️'),
(5, 'cafe.jpg',      'Café da manhã',                 '☕'),
(6, 'recepcao.jpg',  'Recepção',                      '🛎️');

-- -------------------------------------------------------------
--  ETAPAS
-- -------------------------------------------------------------
INSERT INTO etapas (id, ordem, slug, icone, titulo, resumo, fala_pocoto, conteudo_html) VALUES

(1, 1, 'conheca-a-pousada', '🏡', 'Conheça a Pousada Jovimar',
 'Nossa casa, nossa história e tudo o que oferecemos aos hóspedes.',
 'Ôôô, seja bem-vindo(a)! Eu sou o Pocoto, o mascote da Jovimar! Antes de tudo, bora conhecer a nossa casa? 🐴💚',
 '<p class="lead">A <strong>Pousada Jovimar</strong> fica em <strong>Aparecida – SP</strong>, pertinho do Santuário Nacional. Recebemos romeiros, famílias e grupos que vêm em busca de <strong>fé, descanso e lazer</strong> – e a recepção é o primeiro sorriso que eles encontram. 😊</p>

<h3>O que oferecemos</h3>
<div class="grid-icones">
  <div class="mini-card"><span>🏊</span><strong>2 piscinas externas</strong><small>+ piscina infantil</small></div>
  <div class="mini-card"><span>☕</span><strong>Café da manhã</strong><small>incluso na diária</small></div>
  <div class="mini-card"><span>🍽️</span><strong>Restaurante</strong><small>no local</small></div>
  <div class="mini-card"><span>🚗</span><strong>Estacionamento</strong><small>gratuito</small></div>
  <div class="mini-card"><span>📶</span><strong>Wi-Fi</strong><small>gratuito</small></div>
  <div class="mini-card"><span>🐾</span><strong>Pet friendly</strong><small>consulte as regras</small></div>
</div>

<h3>Horários que todo recepcionista sabe de cor</h3>
<div class="horarios">
  <div><span>🔑</span><small>Check-in</small><strong>a partir das 14h</strong></div>
  <div><span>🧳</span><small>Check-out</small><strong>até as 12h</strong></div>
</div>

<div class="dica"><strong>💡 Lembre-se:</strong> você é a vitrine da pousada. O jeito que o hóspede é recebido define a lembrança que ele leva para casa.</div>'),

(2, 2, 'apresentacao-pessoal', '👕', 'Apresentação pessoal',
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

(3, 3, 'pop-recepcao', '📋', 'POP da Recepção',
 'O Procedimento Operacional Padrão: como fazemos cada tarefa.',
 'O POP é o nosso manual de bolso! Ele garante que todo mundo faça do mesmo jeito certinho. Lê com calma, viu? 📋',
 '<p class="lead">O <strong>POP (Procedimento Operacional Padrão)</strong> descreve, passo a passo, como cada rotina da recepção deve ser feita. Ele garante que <strong>todo hóspede receba o mesmo atendimento de qualidade</strong>, não importa quem esteja no balcão.</p>

<div class="dica"><strong>📄 Importante:</strong> o documento oficial abaixo é a referência. O resumo desta página serve só para fixar os pontos principais.</div>

<h3>Os momentos-chave do turno</h3>
<ol class="passos">
  <li><strong>Início do turno:</strong> leia as anotações da passagem de turno, confira as chegadas e saídas do dia e organize o balcão.</li>
  <li><strong>Check-in (a partir das 14h):</strong> receba com sorriso, confira documento e reserva, registre no sistema, informe horários e regras e apresente a pousada.</li>
  <li><strong>Durante a estadia:</strong> registre pedidos e consumos, repasse demandas aos setores e acompanhe até a solução.</li>
  <li><strong>Check-out (até as 12h):</strong> confira consumos, feche a conta, receba o pagamento, agradeça e convide para voltar.</li>
  <li><strong>Fim do turno:</strong> confira o caixa e registre tudo o que ficou pendente para o próximo colega.</li>
</ol>'),

(4, 4, 'atendimento-ao-cliente', '🤝', 'Atendimento ao cliente',
 'Como tratar o hóspede – do “bom dia” à solução de problemas.',
 'Aqui é onde a mágica acontece! Hóspede bem tratado sempre volta – e ainda traz a família inteira! 😄',
 '<p class="lead">Na Jovimar, o hóspede é recebido como visita em casa: com <strong>carinho, atenção e respeito</strong>. Veja os pilares do nosso atendimento e, em seguida, o documento completo.</p>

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

(5, 5, 'sistema-techotel', '💻', 'Sistema Techotel',
 'Vídeo-aulas do software Techotel (Techside) usado na recepção.',
 'Hora de ficar craque no Techotel! Assiste aos vídeos na ordem e, se der, pratica junto com um colega. 💻🐴',
 '<p class="lead">O <strong>Techotel</strong> (da <strong>Techside</strong>) é o sistema onde registramos <strong>reservas, check-ins, consumos e check-outs</strong>. Assista aos vídeos na ordem – cada um mostra uma rotina do dia a dia.</p>
<div class="dica"><strong>💡 Dica do Pocoto:</strong> pause o vídeo e repita o passo no sistema (em ambiente de teste ou acompanhado de um colega). Aprender fazendo fixa muito mais!</div>'),

(6, 6, 'mensagens-automaticas', '💬', 'Mensagens aos hóspedes',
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
--  VÍDEOS E DOCUMENTOS DO DRIVE
--  Preencha drive_id com o código do link de cada arquivo.
--  (No Drive: botão direito > Compartilhar > "Qualquer pessoa com o link")
-- -------------------------------------------------------------
INSERT INTO midias (etapa_id, ordem, tipo, titulo, descricao, drive_id) VALUES
(1, 1, 'video',     'Apresentação da Pousada Jovimar', 'Um passeio pela pousada.', NULL),
(3, 1, 'documento', 'POP – Procedimento Operacional Padrão da Recepção', 'Documento oficial com todos os procedimentos.', NULL),
(4, 1, 'documento', 'Tratativa com o cliente', 'Orientações completas de atendimento ao hóspede.', NULL),
(2, 1, 'documento', 'Instruções sobre roupas e uniformes', 'Documento oficial de apresentação pessoal.', NULL),
(5, 1, 'video',     'Techotel – Acesso e visão geral do sistema', NULL, NULL),
(5, 2, 'video',     'Techotel – Nova reserva', NULL, NULL),
(5, 3, 'video',     'Techotel – Check-in', NULL, NULL),
(5, 4, 'video',     'Techotel – Lançamento de consumos', NULL, NULL),
(5, 5, 'video',     'Techotel – Check-out e fechamento de conta', NULL, NULL);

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

🗓️ *Entrada:* [dia/mês] – a partir das *14h*
🗓️ *Saída:* [dia/mês] – até as *12h*
👥 *Hóspedes:* [quantidade]
🛏️ *Acomodação:* [tipo de quarto]

💰 *Valor total:* R$ [valor]
☕ *Café da manhã incluso!*

Para garantir sua reserva, é só me avisar que eu envio as formas de pagamento. 😉'),

(3, 'Reserva', '✅', 'Confirmação de reserva', 'Após o pagamento/sinal ser confirmado.',
'Oba, {nome}! Sua reserva está *CONFIRMADA*! 🎉💚

📌 *Resumo da reserva*
🗓️ *Entrada:* [dia/mês] – a partir das *14h*
🗓️ *Saída:* [dia/mês] – até as *12h*
🛏️ *Acomodação:* [tipo de quarto]
👥 *Hóspedes:* [quantidade]

No check-in, lembre-se de apresentar um *documento com foto* de todos os hóspedes. 🪪

Qualquer dúvida, estou à disposição. Até breve! 🤠'),

(4, 'Pré-chegada', '📍', 'Lembrete da véspera', 'Um dia antes da chegada.',
'Olá, {nome}! 😊

Passando para lembrar que *amanhã* é o dia da sua chegada à *Pousada Jovimar*! 🎉

🔑 *Check-in:* a partir das *14h*
📍 *Endereço:* Rua Itajubá, 30 – Aparecida/SP
🚗 Temos *estacionamento gratuito*.

Desejamos uma ótima viagem! Estamos te esperando. 💚🤠'),

(5, 'Pré-chegada', '🗺️', 'Localização', 'Quando o hóspede pede o endereço.',
'Claro, {nome}! 😊

📍 *Pousada Jovimar*
*Rua Itajubá, 30 – Aparecida/SP*

🗺️ Localização no mapa: [cole aqui o link do Google Maps]

Qualquer dificuldade no caminho, é só nos chamar! 💚'),

(6, 'Estadia', '🏡', 'Boas-vindas na chegada', 'Logo após o check-in.',
'Seja muito bem-vindo(a), {nome}! 💚🤠

Que alegria ter você com a gente! Algumas informações para aproveitar ao máximo:

☕ *Café da manhã:* [horário]
🏊 *Piscinas:* [horário de funcionamento]
📶 *Wi-Fi:* rede *[nome da rede]* – senha *[senha]*
🧳 *Check-out:* até as *12h*

Precisando de qualquer coisa, a recepção está à disposição! 😊'),

(7, 'Estadia', '🧳', 'Aviso de check-out', 'Na manhã do dia de saída.',
'Bom dia, {nome}! ☀️

Esperamos que a sua estadia esteja sendo maravilhosa! 💚

Lembramos que o *check-out é até as 12h*. Quando estiver pronto(a), é só passar na recepção para fecharmos a conta. 🧾

Estamos à disposição! 🤠'),

(8, 'Pós-estadia', '⭐', 'Agradecimento e avaliação', 'Depois do check-out.',
'Olá, {nome}! 💚

Muito obrigado por escolher a *Pousada Jovimar*! 🙏🤠
Foi uma alegria receber você.

Se puder, deixe sua *avaliação* – sua opinião nos ajuda muito a melhorar: ⭐
[link de avaliação]

Esperamos te ver de novo em breve! Volte sempre! 😊'),

(9, 'Geral', '🌙', 'Fora do horário', 'Resposta quando não for possível atender na hora.',
'Olá, {nome}! 😊

Recebemos sua mensagem e *responderemos o mais breve possível*.

Agradecemos a paciência e o carinho! 💚🤠
*Pousada Jovimar*');

-- -------------------------------------------------------------
--  PERGUNTAS DE CHECAGEM (uma por etapa)
-- -------------------------------------------------------------
INSERT INTO perguntas (etapa_id, ordem, pergunta, opcao_a, opcao_b, opcao_c, opcao_d, correta, explicacao) VALUES
(1, 1, 'Quais são os horários de check-in e check-out da Pousada Jovimar?',
 'Check-in às 12h e check-out às 14h', 'Check-in a partir das 14h e check-out até as 12h',
 'Check-in às 10h e check-out às 10h', 'Não existe horário definido', 'b',
 'Check-in a partir das 14h e check-out até as 12h.'),
(2, 1, 'Hoje é quinta-feira. Qual uniforme você deve usar?',
 'Uniforme antigo', 'Roupa livre', 'Uniforme novo (verde-claro)', 'Qualquer um dos dois', 'c',
 'De quinta a domingo e nos feriados usamos o uniforme novo (verde-claro).'),
(3, 1, 'Para que serve o POP?',
 'Para padronizar como cada tarefa deve ser feita', 'Para controlar o ponto dos funcionários',
 'É o cardápio do restaurante', 'Para registrar reclamações', 'a',
 'O POP garante que todos façam cada rotina do mesmo jeito, com qualidade.'),
(4, 1, 'Um hóspede chega irritado na recepção. Qual é o primeiro passo?',
 'Explicar que a culpa não é sua', 'Pedir para ele voltar mais tarde',
 'Escutar com calma, sem interromper', 'Chamar a segurança', 'c',
 'Primeiro escutamos com calma e empatia; depois buscamos a solução.'),
(5, 1, 'O que é registrado no sistema Techotel?',
 'Apenas a escala de funcionários', 'Reservas, check-ins, consumos e check-outs',
 'Somente o estoque da cozinha', 'Nada, ele é só de consulta', 'b',
 'O Techotel concentra reservas, check-ins, consumos e check-outs.'),
(6, 1, 'No WhatsApp, como deixar uma palavra em negrito?',
 'Entre asteriscos: *palavra*', 'Entre aspas: "palavra"', 'Em LETRAS MAIÚSCULAS', 'Entre parênteses: (palavra)', 'a',
 'No WhatsApp, o texto entre asteriscos aparece em negrito.');

-- -------------------------------------------------------------
--  AVALIAÇÃO FINAL (10 questões gerais)
-- -------------------------------------------------------------
INSERT INTO perguntas (etapa_id, ordem, pergunta, opcao_a, opcao_b, opcao_c, opcao_d, correta, explicacao) VALUES
(NULL, 1, 'Qual uniforme deve ser usado de segunda a quarta-feira?',
 'Uniforme novo (verde-claro)', 'Uniforme antigo', 'Roupa social', 'Camiseta própria', 'b',
 'De segunda a quarta-feira usamos o uniforme antigo.'),
(NULL, 2, 'Em um feriado que cai numa terça-feira, qual uniforme usar?',
 'Uniforme antigo, porque é terça', 'Roupa livre', 'Uniforme novo (verde-claro)', 'Tanto faz', 'c',
 'Feriados seguem a regra do fim de semana: uniforme novo (verde-claro).'),
(NULL, 3, 'Qual calça está dentro do padrão da recepção?',
 'Legging preta', 'Jeans azul-escuro ou preto', 'Calça bege de linho', 'Jeans branco', 'b',
 'O padrão é calça jeans, de preferência azul-escuro ou preta.'),
(NULL, 4, 'Quem optar por bermuda deve usar qual comprimento?',
 'Acima do joelho', 'Na altura do meio da coxa', 'Abaixo dos joelhos', 'Qualquer comprimento', 'c',
 'Bermudas são permitidas somente com comprimento abaixo dos joelhos.'),
(NULL, 5, 'Qual destes calçados NÃO é permitido?',
 'Tênis', 'Sandália fechada', 'Sapato fechado', 'Rasteirinha', 'd',
 'Calçado fechado é obrigatório; rasteirinhas e papetes abertas não são permitidas.'),
(NULL, 6, 'Sobre os cabelos durante o expediente, o correto é:',
 'Manter a parte da frente presa e organizada', 'Sempre soltos', 'Usar boné', 'Não há orientação', 'a',
 'A frente deve ficar presa: coque, trança ou piranha.'),
(NULL, 7, 'Um hóspede pergunta a partir de que horas pode entrar no quarto. Você responde:',
 'A partir das 10h', 'A partir das 12h', 'A partir das 14h', 'A qualquer hora', 'c',
 'O check-in é a partir das 14h.'),
(NULL, 8, 'Até que horas o hóspede deve fazer o check-out?',
 'Até as 10h', 'Até as 12h', 'Até as 14h', 'Até as 18h', 'b',
 'O check-out é até as 12h.'),
(NULL, 9, 'Antes de enviar uma mensagem pronta ao hóspede, você deve:',
 'Enviar do jeito que está, com os colchetes', 'Apagar todos os emojis',
 'Conferir o nome e trocar o que está entre [colchetes]', 'Escrever tudo em maiúsculas', 'c',
 'Sempre personalize: nome do hóspede, datas, valores e demais campos entre colchetes.'),
(NULL, 10, 'Qual atitude representa o atendimento da Pousada Jovimar?',
 'Atender olhando o celular', 'Receber com sorriso, escutar e buscar solução',
 'Responder só o que foi perguntado, sem cumprimentar', 'Deixar o problema para o próximo turno', 'b',
 'Cordialidade, escuta e solução: é assim que o hóspede se sente em casa. 💚');
