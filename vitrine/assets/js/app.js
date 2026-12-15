
import {
    carregarProdutos,
    carregarCategorias,
    escaparHTML
} from './produtos.js';

const grid = document.getElementById('showcaseGrid');
const filters = document.getElementById('filters');

let produtos = [];

function criarCartao(produto) {
    const titulo = escaparHTML(produto.nome);
    const categoria = escaparHTML(produto.categoria || '');
    const descricao = escaparHTML(produto.descricao || '');
    const id = encodeURIComponent(produto.id);

    const imagem = produto.imagem
        ? escaparHTML(produto.imagem)
        : '';

    return `
        <article class="tile">
            <div class="visual">
                ${imagem
                    ? `<img src="${imagem}"
                            alt="${titulo}"
                            loading="lazy">`
                    : `<div class="visual__placeholder">
                           <span>SustainaTrip</span>
                       </div>`
                }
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

    if (botaoTudo) {
        filters.appendChild(botaoTudo);
    }

    categorias.forEach(categoria => {
        const button = document.createElement('button');

        button.className = 'filter';
        button.type = 'button';
        button.dataset.filter = categoria.id;
        button.textContent = categoria.nome;
        button.setAttribute('aria-pressed', 'false');

        filters.appendChild(button);
    });
}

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

async function iniciar() {
    try {
        const [dadosProdutos, categorias] = await Promise.all([
            carregarProdutos(),
            carregarCategorias()
        ]);

        produtos = dadosProdutos.filter(item => item.ativo === true);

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
