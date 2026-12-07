-- =============================================================
--  Treinamento da Recepção – Pousada Jovimar
--  Estrutura do banco de dados (SQLite)
-- =============================================================

-- Informações gerais da pousada (chave/valor)
CREATE TABLE info (
    chave  TEXT PRIMARY KEY,
    valor  TEXT NOT NULL
);

-- Etapas do treinamento, na ordem em que devem ser feitas
CREATE TABLE etapas (
    id            INTEGER PRIMARY KEY,
    ordem         INTEGER NOT NULL UNIQUE,
    slug          TEXT    NOT NULL UNIQUE,   -- nome do arquivo: etapa-<slug>.html
    icone         TEXT    NOT NULL,          -- emoji do card
    titulo        TEXT    NOT NULL,
    resumo        TEXT    NOT NULL,          -- frase curta do card na página inicial
    fala_pocoto   TEXT    NOT NULL,          -- o que o Pocotó diz ao abrir a etapa
    conteudo_html TEXT    NOT NULL           -- conteúdo principal (HTML)
);

-- Vídeos e documentos ligados a cada etapa. Use UM dos dois:
--   arquivo  = arquivo dentro de static/ (ex.: videos/walk-in.mp4)
--   drive_id = código do link do Google Drive:
--              https://drive.google.com/file/d/<<ESTE CÓDIGO>>/view
CREATE TABLE midias (
    id        INTEGER PRIMARY KEY,
    etapa_id  INTEGER NOT NULL REFERENCES etapas(id),
    ordem     INTEGER NOT NULL DEFAULT 0,
    tipo      TEXT    NOT NULL CHECK (tipo IN ('video', 'documento')),
    titulo    TEXT    NOT NULL,
    descricao TEXT,
    arquivo   TEXT,                           -- caminho dentro de static/
    duracao   INTEGER,                        -- duração do vídeo em segundos
    drive_id  TEXT                            -- deixe NULL até ter o código
);

-- Fotos da pousada (arquivos em static/fotos/)
CREATE TABLE fotos (
    id      INTEGER PRIMARY KEY,
    ordem   INTEGER NOT NULL,
    arquivo TEXT    NOT NULL,                 -- ex.: piscina.jpg
    legenda TEXT    NOT NULL,
    icone   TEXT    NOT NULL                  -- usado enquanto a foto não existir
);

-- Mensagens prontas (copia e cola) para os hóspedes
CREATE TABLE mensagens (
    id        INTEGER PRIMARY KEY,
    ordem     INTEGER NOT NULL,
    categoria TEXT    NOT NULL,
    icone     TEXT    NOT NULL,
    titulo    TEXT    NOT NULL,
    quando    TEXT    NOT NULL,               -- quando usar a mensagem
    texto     TEXT    NOT NULL                -- *negrito* no padrão do WhatsApp
);

-- Perguntas: etapa_id preenchido = pergunta de checagem da etapa
--            etapa_id NULL       = pergunta da avaliação final
CREATE TABLE perguntas (
    id         INTEGER PRIMARY KEY,
    etapa_id   INTEGER REFERENCES etapas(id),
    ordem      INTEGER NOT NULL,
    pergunta   TEXT    NOT NULL,
    opcao_a    TEXT    NOT NULL,
    opcao_b    TEXT    NOT NULL,
    opcao_c    TEXT    NOT NULL,
    opcao_d    TEXT    NOT NULL,
    correta    TEXT    NOT NULL CHECK (correta IN ('a', 'b', 'c', 'd')),
    explicacao TEXT    NOT NULL
);
