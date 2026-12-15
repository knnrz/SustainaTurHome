
const DATA_PATH = new URL('../../data/', import.meta.url);

export async function carregarProdutos() {
    const response = await fetch(
        new URL('produtos.json', DATA_PATH)
    );

    if (!response.ok) {
        throw new Error('Não foi possível carregar os produtos.');
    }

    return response.json();
}

export async function carregarCategorias() {
    const response = await fetch(
        new URL('categorias.json', DATA_PATH)
    );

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
