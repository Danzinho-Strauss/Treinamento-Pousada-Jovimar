# 🐴 Treinamento da Recepção – Pousada Jovimar

Site de treinamento por etapas, com o mascote **Pocotó**, mensagens prontas para copiar e colar
e avaliação final com certificado de boas-vindas.

**Tecnologias:** Python (gerador) · SQL/SQLite (conteúdo) · HTML/CSS/JS (site) · GitHub Pages (hospedagem).

## Como funciona

```
database/schema.sql   → estrutura das tabelas
database/dados.sql    → TODO o conteúdo (etapas, vídeos, mensagens, perguntas, fotos)
build.py              → lê o SQL e gera as páginas em site/
templates/base.html   → moldura comum das páginas
static/               → CSS, JavaScript, Pocotó, logo e fotos
```

O GitHub Pages só hospeda páginas estáticas; por isso o Python roda **na hora de publicar**
(GitHub Actions) e gera o HTML a partir do banco. O progresso de cada colaborador fica salvo no
próprio navegador.

## Testar no computador

```bash
python build.py
python -m http.server -d site 8000
# abra http://localhost:8000
```

## Publicar no GitHub (uma vez só)

1. Crie um repositório no GitHub (ex.: `treinamento-jovimar`) e envie estes arquivos.
2. No repositório: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
3. Pronto: a cada alteração enviada para a branch `main`, o site é atualizado sozinho em
   `https://SEU-USUARIO.github.io/treinamento-jovimar/`.

## Vídeos e documentos

Os 15 vídeos ficam em `static/videos/` (capas em `static/videos/capas/`) e o POP em `static/docs/`.
Para **adicionar um vídeo novo**:

1. Copie o `.mp4` para `static/videos/` (nome sem acentos/espaços, ex.: `novo-video.mp4`).
2. Em `database/dados.sql`, na tabela `midias`, adicione uma linha:
   ```sql
   (7, 7, 'video', 'Título do vídeo', 'Descrição curta', 'videos/novo-video.mp4', 60, NULL),
   ```
   (etapa, ordem, tipo, título, descrição, arquivo, duração em segundos, drive_id)
3. Opcional: gere a capa com `ffmpeg -ss 10 -i static/videos/novo-video.mp4 -frames:v 1 -vf scale=640:-1 static/videos/capas/novo-video.jpg`

Também dá para usar um arquivo do **Google Drive** (compartilhado como "qualquer pessoa com o link"):
deixe `arquivo` como `NULL` e coloque o código do link (`/file/d/`**`CÓDIGO`**`/view`) em `drive_id`.

> Cada arquivo no GitHub pode ter até 100 MB; o site inteiro, até 1 GB.

## Editar conteúdo

| Quero mudar…                       | Onde, em `database/dados.sql` |
|------------------------------------|-------------------------------|
| Texto de uma etapa / fala do Pocotó | tabela `etapas`               |
| Mensagens de WhatsApp               | tabela `mensagens` (`*negrito*`, `{nome}`, `{atendente}`, `[campo]`) |
| Perguntas da avaliação              | tabela `perguntas` (`etapa_id` NULL = avaliação final) |
| Fotos e legendas                    | tabela `fotos` + arquivos em `static/fotos/` |
| Endereço, horários, link do Drive   | tabela `info` |
| Cores                               | início de `static/css/style.css` |

> ⚠️ Confira o **endereço** (as plataformas de reserva mostram ora nº 20, ora nº 30) antes de publicar.
