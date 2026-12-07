# 🐴 Treinamento da Recepção – Pousada Jovimar

Site de treinamento por etapas, com o mascote **Pocoto**, mensagens prontas para copiar e colar
e avaliação final com certificado de boas-vindas.

**Tecnologias:** Python (gerador) · SQL/SQLite (conteúdo) · HTML/CSS/JS (site) · GitHub Pages (hospedagem).

## Como funciona

```
database/schema.sql   → estrutura das tabelas
database/dados.sql    → TODO o conteúdo (etapas, vídeos, mensagens, perguntas, fotos)
build.py              → lê o SQL e gera as páginas em site/
templates/base.html   → moldura comum das páginas
static/               → CSS, JavaScript, Pocoto, logo e fotos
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

## Colocar os vídeos e documentos do Drive

1. No Drive, clique com o botão direito no arquivo → **Compartilhar** → *Qualquer pessoa com o link*.
2. Copie o link: `https://drive.google.com/file/d/`**`1AbC...xyz`**`/view` — o trecho em negrito é o **ID**.
3. Em `database/dados.sql`, na tabela `midias`, troque o `NULL` do final da linha pelo ID entre aspas:
   ```sql
   (5, 3, 'video', 'Techotel – Check-in', NULL, '1AbC...xyz'),
   ```
4. Para adicionar mais vídeos, copie uma linha e mude ordem/título/ID.
   Documentos do Google Docs também funcionam (use o ID do link `/document/d/ID/`).

## Editar conteúdo

| Quero mudar…                       | Onde, em `database/dados.sql` |
|------------------------------------|-------------------------------|
| Texto de uma etapa / fala do Pocoto | tabela `etapas`               |
| Mensagens de WhatsApp               | tabela `mensagens` (`*negrito*`, `{nome}`, `{atendente}`, `[campo]`) |
| Perguntas da avaliação              | tabela `perguntas` (`etapa_id` NULL = avaliação final) |
| Fotos e legendas                    | tabela `fotos` + arquivos em `static/fotos/` |
| Endereço, horários, link do Drive   | tabela `info` |
| Cores                               | início de `static/css/style.css` |

> ⚠️ Confira o **endereço** (as plataformas de reserva mostram ora nº 20, ora nº 30) e os
> horários antes de publicar.
