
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
            item.id === id && item.ativo === true
        );

        if (!produto) {
            throw new Error('Produto não encontrado.');
        }

        const titulo = escaparHTML(produto.nome);
        const descricao = escaparHTML(produto.descricao || '');
        const destino = escaparHTML(produto.destino || '');
        const categoria = escaparHTML(produto.categoria || '');
        const imagem = produto.imagem
            ? escaparHTML(produto.imagem)
            : '';

        const url = linkSeguro(produto.link_orcamento || '');

        document.title = `${produto.nome} | SustainaTrip`;

        container.innerHTML = `
            <p class="eyebrow">${categoria}</p>

            <h1>${titulo}</h1>

            ${imagem ? `
                <img class="product-image"
                     src="${imagem}"
                     alt="${titulo}">
            ` : ''}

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
                Valores, condições e disponibilidade estão
                sujeitos à confirmação no momento da consulta.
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
