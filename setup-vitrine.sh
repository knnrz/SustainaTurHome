
#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "=================================="
echo " SUSTAINATRIP | SETUP DA VITRINE"
echo "=================================="

# Verificar diretório do projeto
if [ ! -f "index.html" ]; then
    echo "ERRO: index.html não encontrado."
    echo "Execute este script na raiz do site."
    exit 1
fi

# Criar arquivo somente se ainda não existir
create_file() {
    local file="$1"

    if [ -e "$file" ]; then
        echo "[EXISTENTE] $file - preservado"
    else
        mkdir -p "$(dirname "$file")"
        cat > "$file"
        echo "[CRIADO] $file"
    fi
}

# ======================================
# DIRETÓRIOS
# ======================================

mkdir -p vitrine/assets/css
mkdir -p vitrine/assets/js
mkdir -p vitrine/assets/img/cruzeiros
mkdir -p vitrine/assets/img/destinos
mkdir -p vitrine/assets/img/hospedagens
mkdir -p vitrine/assets/img/experiencias
mkdir -p vitrine/data

# ======================================
# VITRINE | PÁGINA PRINCIPAL
# ======================================

create_file vitrine/index.html <<'EOF'
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#03060e">

    <title>Vitrine | SustainaTrip Turismo</title>

    <meta name="description"
          content="Conheça produtos, viagens e experiências selecionadas pela SustainaTrip Turismo.">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,200..700;1,9..144,200..700&family=Inter:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="./assets/css/vitrine.css">

    <script type="module"
            src="./assets/js/app.js"></script>
</head>

<body>

<header class="top">
    <div class="wrap top__inner">

        <a class="brand" href="../index.html">
            <span class="brand__symbol">S</span>
            <span>SustainaTrip</span>
        </a>

        <a class="close" href="../index.html">
            Voltar ao site
        </a>

    </div>
</header>

<main>

    <section class="hero">
        <div class="wrap">

            <p class="eyebrow">SustainaTrip Turismo apresenta</p>

            <h1>
                Viagens que começam
                <em>com novas possibilidades.</em>
            </h1>

            <p class="lead">
                Explore uma seleção de viagens, destinos,
                hospedagens e experiências.
            </p>

            <nav class="filters"
                 id="filters"
                 aria-label="Categorias de produtos">

                <button class="filter"
                        data-filter="all"
                        aria-pressed="true">
                    Tudo
                </button>

            </nav>

        </div>
    </section>

    <section class="section">
        <div class="wrap">

            <div class="section-head">
                <div>
                    <p class="eyebrow">Nossa seleção</p>
                    <h2>Em destaque</h2>
                </div>

                <p>
                    Produtos e oportunidades selecionados
                    para sua próxima viagem.
                </p>
            </div>

            <div class="grid" id="showcaseGrid">

                <p class="loading">Carregando produtos...</p>

            </div>

            <p class="notice">
                Valores, condições e disponibilidade estão
                sujeitos à confirmação no momento da consulta.
            </p>

        </div>
    </section>

</main>

<footer class="footer">
    <div class="wrap">
        © 2026 SustainaTrip Turismo.
    </div>
</footer>

</body>
</html>
EOF

# ======================================
# PRODUTO | DETALHES
# ======================================

create_file vitrine/produto.html <<'EOF'
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#03060e">

    <title>Produto | SustainaTrip Turismo</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,200..700;1,9..144,200..700&family=Inter:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet" href="./assets/css/vitrine.css">

    <script type="module" src="./assets/js/produto.js"></script>
</head>

<body>

<header class="top">
    <div class="wrap top__inner">

        <a class="brand" href="./index.html">
            <span class="brand__symbol">S</span>
            <span>SustainaTrip</span>
        </a>

        <a class="close" href="./index.html">
            Voltar à vitrine
        </a>

    </div>
</header>

<main class="section">
    <div class="wrap" id="productDetail">
        <p class="loading">Carregando produto...</p>
    </div>
</main>

<footer class="footer">
    <div class="wrap">
        © 2026 SustainaTrip Turismo.
    </div>
</footer>

</body>
</html>
EOF

# ======================================
# CSS | IDENTIDADE VISUAL
# ======================================

create_file vitrine/assets/css/vitrine.css <<'EOF'
:root {
    --ink: #03060e;
    --forest: #0f1813;
    --surface: #141c17;
    --line: rgba(240,236,224,.1);
    --cream: #f0ece0;
    --muted: #9a9d96;
    --sage: #7a9d5f;
    --gold: #d4a053;
    --serif: 'Fraunces', Georgia, serif;
    --sans: 'Inter', system-ui, sans-serif;
}

* {
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    margin: 0;
    background: var(--ink);
    color: var(--cream);
    font: 400 15px/1.65 var(--sans);
}

a {
    color: inherit;
}

.wrap {
    width: min(1180px, calc(100% - 48px));
    margin: auto;
}

.top {
    position: sticky;
    top: 0;
    z-index: 5;
    background: rgba(3,6,14,.92);
    backdrop-filter: blur(16px);
    border-bottom: 1px solid var(--line);
}

.top__inner {
    min-height: 76px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
}

.brand {
    display: flex;
    align-items: center;
    gap: 10px;
    text-decoration: none;
    font: 400 1.1rem var(--serif);
}

.brand__symbol {
    display: grid;
    place-items: center;
    width: 34px;
    height: 34px;
    border: 1px solid var(--gold);
    border-radius: 50%;
    color: var(--gold);
}

.close {
    padding: 9px 16px;
    border: 1px solid var(--line);
    border-radius: 99px;
    text-decoration: none;
    font-size: .8rem;
}

.close:hover {
    border-color: var(--gold);
    color: var(--gold);
}

.hero {
    padding: clamp(65px, 10vw, 118px) 0 65px;
    background:
        radial-gradient(ellipse at 80% 10%, rgba(122,157,95,.14), transparent 42%),
        linear-gradient(180deg, #0b120e, var(--ink));
}

.eyebrow {
    color: var(--gold);
    font-size: .68rem;
    letter-spacing: .28em;
    text-transform: uppercase;
    font-weight: 600;
}

h1, h2, h3 {
    font-family: var(--serif);
    font-weight: 300;
    line-height: 1.12;
    letter-spacing: -.025em;
}

h1 {
    max-width: 850px;
    font-size: clamp(2.8rem, 7vw, 6rem);
    margin: 22px 0;
}

h1 em, h2 em {
    color: var(--gold);
    font-weight: 300;
}

.lead {
    max-width: 650px;
    color: var(--muted);
    font-size: 1.04rem;
}

.filters {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    margin-top: 34px;
}

.filter {
    padding: 9px 15px;
    border: 1px solid var(--line);
    border-radius: 99px;
    background: transparent;
    color: var(--muted);
    cursor: pointer;
}

.filter[aria-pressed="true"],
.filter:hover {
    background: rgba(212,160,83,.12);
    border-color: var(--gold);
    color: var(--gold);
}

.section {
    padding: 58px 0;
}

.section-head {
    display: flex;
    justify-content: space-between;
    align-items: end;
    gap: 20px;
    margin-bottom: 28px;
}

h2 {
    font-size: clamp(2rem, 4vw, 3.2rem);
    margin: 10px 0;
}

.section-head > p {
    max-width: 480px;
    color: var(--muted);
}

.grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 18px;
}

.tile {
    display: flex;
    flex-direction: column;
    min-width: 0;
    overflow: hidden;
    border: 1px solid var(--line);
    border-radius: 18px;
    background: var(--surface);
}

.visual {
    aspect-ratio: 16 / 10;
    overflow: hidden;
    background: linear-gradient(135deg, #26382c, #121a15);
}

.visual img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
    transition: transform .5s;
}

.tile:hover .visual img {
    transform: scale(1.04);
}

.tile__body {
    flex: 1;
    display: flex;
    flex-direction: column;
    padding: 20px;
}

.tile__meta {
    color: var(--sage);
    font-size: .68rem;
    letter-spacing: .16em;
    text-transform: uppercase;
}

h3 {
    font-size: 1.5rem;
    margin: 9px 0;
}

.tile p {
    flex: 1;
    color: var(--muted);
    font-size: .88rem;
}

.actions {
    margin-top: 12px;
}

.action {
    display: inline-flex;
    padding: 10px 16px;
    border-radius: 99px;
    background: var(--gold);
    color: var(--ink);
    font-size: .78rem;
    font-weight: 700;
    text-decoration: none;
}

.action:hover {
    opacity: .85;
}

.notice {
    margin-top: 28px;
    padding: 16px 18px;
    border-left: 2px solid var(--gold);
    background: rgba(212,160,83,.06);
    color: var(--muted);
    font-size: .82rem;
}

.footer {
    padding: 35px 0 48px;
    border-top: 1px solid var(--line);
    color: var(--muted);
    font-size: .78rem;
}

.loading,
.empty,
.error {
    color: var(--muted);
    padding: 24px 0;
}

.product-image {
    width: 100%;
    max-height: 520px;
    object-fit: cover;
    border-radius: 18px;
}

.product-description {
    max-width: 750px;
    color: var(--muted);
}

@media (max-width: 850px) {
    .grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .section-head {
        display: block;
    }
}

@media (max-width: 560px) {
    .wrap {
        width: min(100% - 32px, 1180px);
    }

    .grid {
        grid-template-columns: 1fr;
    }

    .top__inner {
        min-height: 66px;
    }

    .hero {
        padding-top: 60px;
    }
}

@media (prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        scroll-behavior: auto !important;
        transition: none !important;
    }
}
EOF

# ======================================
# JSON | CATEGORIAS
# ======================================

create_file vitrine/data/categorias.json <<'EOF'
[
    {
        "id": "cruzeiros",
        "nome": "Cruzeiros"
    },
    {
        "id": "destinos",
        "nome": "Destinos & viagens"
    },
    {
        "id": "hospedagens",
        "nome": "Hospedagens"
    },
    {
        "id": "experiencias",
        "nome": "Experiências"
    },
    {
        "id": "transportes",
        "nome": "Transportes"
    }
]
EOF

# ======================================
# JSON | PRODUTOS
# ======================================

create_file vitrine/data/produtos.json <<'EOF'
[]
EOF

# ======================================
# JSON | OFERTAS
# ======================================

create_file vitrine/data/ofertas.json <<'EOF'
[]
EOF

# ======================================
# JS | CARREGAMENTO DOS PRODUTOS
# ======================================

create_file vitrine/assets/js/produtos.js <<'EOF'
const DATA_PATH = './data/';

export async function carregarProdutos() {
    const response = await fetch(`${DATA_PATH}produtos.json`);

    if (!response.ok) {
        throw new Error('Não foi possível carregar os produtos.');
    }

    return response.json();
}

export async function carregarCategorias() {
    const response = await fetch(`${DATA_PATH}categorias.json`);

    if (!response.ok) {
        throw new Error('Não foi possível carregar as categorias.');
    }

    return response.json();
}

export function escaparHTML(valor = '') {
    return String(valor).replace(/[&<>"']/g, caractere => ({
        '&': '&amp;',
        '<': '&lt;',
        '>': '&gt;',
        '"': '&quot;',
        "'": '&#039;'
    })[caractere]);
}

export function linkSeguro(url) {
    try {
        const endereco = new URL(url);

        return endereco.protocol === 'https:'
            ? endereco.href
            : '#';
    } catch {
        return '#';
    }
}
EOF

# ======================================
# JS | APLICAÇÃO DA VITRINE
# ======================================

create_file vitrine/assets/js/app.js <<'EOF'
import {
    carregarProdutos,
    carregarCategorias,
    escaparHTML,
    linkSeguro
} from './produtos.js';

const grid = document.getElementById('showcaseGrid');
const filters = document.getElementById('filters');

let produtos = [];

function criarCartao(produto) {
    const imagem = escaparHTML(produto.imagem || '');
    const titulo = escaparHTML(produto.titulo);
    const categoria = escaparHTML(produto.categoria);
    const descricao = escaparHTML(produto.descricao || '');
    const id = encodeURIComponent(produto.id);

    return `
        <article class="tile">
            <div class="visual">
                <img src="${imagem}"
                     alt="${titulo}"
                     loading="lazy">
            </div>

            <div class="tile__body">
                <span class="tile__meta">${categoria}</span>

                <h3>${titulo}</h3>

                <p>${descricao}</p>

                <div class="actions">
                    <a class="action"
                       href="./produto.html?id=${id}">
                       Conhecer produto
                    </a>
                </div>
            </div>
        </article>
    `;
}

function renderizarProdutos(lista) {
    if (!lista.length) {
        grid.innerHTML = `
            <p class="empty">
                Novos produtos serão apresentados em breve.
            </p>
        `;
        return;
    }

    grid.innerHTML = lista.map(criarCartao).join('');
}

function criarFiltros(categorias) {
    const botaoTudo = filters.querySelector('[data-filter="all"]');

    filters.innerHTML = '';
    filters.appendChild(botaoTudo);

    categorias.forEach(categoria => {
        const button = document.createElement('button');

        button.className = 'filter';
        button.type = 'button';
        button.dataset.filter = categoria.id;
        button.textContent = categoria.nome;
        button.setAttribute('aria-pressed', 'false');

        filters.appendChild(button);
    });

    filters.addEventListener('click', event => {
        const button = event.target.closest('[data-filter]');

        if (!button) return;

        filters.querySelectorAll('[data-filter]').forEach(item => {
            item.setAttribute(
                'aria-pressed',
                String(item === button)
            );
        });

        const categoria = button.dataset.filter;

        const filtrados = categoria === 'all'
            ? produtos
            : produtos.filter(item => item.categoria === categoria);

        renderizarProdutos(filtrados);
    });
}

async function iniciar() {
    try {
        const [dadosProdutos, categorias] = await Promise.all([
            carregarProdutos(),
            carregarCategorias()
        ]);

        produtos = dadosProdutos.filter(item => item.publicado === true);

        criarFiltros(categorias);
        renderizarProdutos(produtos);

    } catch (error) {
        console.error(error);

        grid.innerHTML = `
            <p class="error">
                Não foi possível carregar a vitrine.
                Tente novamente mais tarde.
            </p>
        `;
    }
}

iniciar();
EOF

# ======================================
# JS | PÁGINA INDIVIDUAL DO PRODUTO
# ======================================

create_file vitrine/assets/js/produto.js <<'EOF'
import {
    carregarProdutos,
    escaparHTML,
    linkSeguro
} from './produtos.js';

const container = document.getElementById('productDetail');

async function iniciarProduto() {
    try {
        const id = new URLSearchParams(window.location.search).get('id');

        if (!id) {
            throw new Error('Produto não informado.');
        }

        const produtos = await carregarProdutos();

        const produto = produtos.find(item =>
            item.id === id && item.publicado === true
        );

        if (!produto) {
            throw new Error('Produto não encontrado.');
        }

        document.title = `${produto.titulo} | SustainaTrip`;

        const imagem = escaparHTML(produto.imagem || '');
        const titulo = escaparHTML(produto.titulo);
        const descricao = escaparHTML(produto.descricao || '');
        const destino = escaparHTML(produto.destino || '');
        const categoria = escaparHTML(produto.categoria || '');

        const url = linkSeguro(produto.link_orcamento || '');

        container.innerHTML = `
            <p class="eyebrow">${categoria}</p>

            <h1>${titulo}</h1>

            <img class="product-image"
                 src="${imagem}"
                 alt="${titulo}">

            <p class="product-description">
                ${descricao}
            </p>

            ${destino ? `<p>Destino: ${destino}</p>` : ''}

            ${url !== '#' ? `
                <div class="actions">
                    <a class="action"
                       href="${url}"
                       target="_blank"
                       rel="noopener noreferrer">
                        Consultar viagem
                    </a>
                </div>
            ` : ''}

            <p class="notice">
                Consulte condições, valores e disponibilidade.
            </p>
        `;

    } catch (error) {
        console.error(error);

        container.innerHTML = `
            <p class="error">
                Não foi possível localizar este produto.
            </p>

            <a class="action" href="./index.html">
                Voltar à vitrine
            </a>
        `;
    }
}

iniciarProduto();
EOF

# ======================================
# DOCUMENTAÇÃO
# ======================================

create_file README.md <<'EOF'
# SustainaTrip Turismo

Site oficial e catálogo digital da SustainaTrip Turismo.

## Vitrine

Projeto independente integrado ao site principal.

### Tecnologias iniciais

- HTML5
- CSS3
- JavaScript ES Modules
- JSON
- GitHub Pages

### Estrutura

- `vitrine/index.html`: catálogo.
- `vitrine/produto.html`: detalhes do produto.
- `vitrine/data/produtos.json`: cadastro de produtos.
- `vitrine/data/ofertas.json`: ofertas comerciais.
- `vitrine/data/categorias.json`: categorias.
- `vitrine/assets/`: recursos visuais e scripts.

### Publicação

A vitrine utiliza caminhos relativos e pode ser hospedada
no GitHub Pages dentro do mesmo repositório do site.

### Evolução prevista

- Painel administrativo.
- API REST própria.
- Banco de dados.
- Integrações autorizadas com fornecedores.
EOF

echo ""
echo "=================================="
echo " ESTRUTURA DA VITRINE PREPARADA"
echo "=================================="
echo ""
find vitrine -maxdepth 4 -type f | sort
echo ""
echo "Arquivos existentes foram preservados."
echo "Revise as alterações antes de publicar."
