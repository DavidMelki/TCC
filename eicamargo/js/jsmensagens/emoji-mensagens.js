document.addEventListener('DOMContentLoaded', async () => {
    const container = document.getElementById('emojiPicker');
    const input = document.getElementById('inputMensagem');

    if (!container || !input || typeof EmojiMart === 'undefined') return;

    // Limpa os emojis fixos antigos e tira o visual da caixinha
    container.innerHTML = '';
    container.style.padding = '0';
    container.style.border = 'none';
    container.style.background = 'transparent';

    try {
        const resposta = await fetch('https://cdn.jsdelivr.net/npm/@emoji-mart/data@1.2.1');
        const dados = await resposta.json();

        const picker = new EmojiMart.Picker({
            data: dados,
            theme: 'light',
            previewPosition: 'none',
            skinTonePosition: 'none',
            onEmojiSelect: (emoji) => {
                // Insere o emoji na posição do cursor
                const inicio = input.selectionStart ?? input.value.length;
                const fim = input.selectionEnd ?? input.value.length;
                input.value = input.value.slice(0, inicio) + emoji.native + input.value.slice(fim);

                const novaPosicao = inicio + emoji.native.length;
                input.focus();
                input.setSelectionRange(novaPosicao, novaPosicao);
            }
        });

        container.appendChild(picker);
    } catch (e) {
        console.error('Não foi possível carregar os emojis:', e);
    }
});