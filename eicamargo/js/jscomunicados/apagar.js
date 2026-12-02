document.addEventListener('click', (e) => {
    const btn = e.target.closest('.btn-apagar-comunicado');
    if (!btn) return;

    e.preventDefault();
    const id = btn.dataset.id;

    Swal.fire({
        title: 'Apagar comunicado?',
        text: 'Essa ação não pode ser desfeita.',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonText: 'Apagar',
        cancelButtonText: 'Cancelar',
        confirmButtonColor: '#e63c3c',
        cancelButtonColor: '#8c8c8c',
        showLoaderOnConfirm: true,
        preConfirm: () => {
            const formData = new FormData();
            formData.append('id', id);

            return fetch('../php/phpcomunicados/excluir_comunicado.php', {
                method: 'POST',
                body: formData
            })
            .then(r => r.json())
            .then(data => {
                if (data.status !== 'success') {
                    throw new Error(data.message || 'Erro ao apagar.');
                }
                return data;
            })
            .catch(err => {
                Swal.showValidationMessage(`Erro: ${err.message}`);
            });
        },
        allowOutsideClick: () => !Swal.isLoading()
    }).then((result) => {
        if (result.isConfirmed) {
            const card = btn.closest('.card-comunicado');
            if (card) card.remove();
            Swal.fire({ icon: 'success', title: 'Apagado!', timer: 1200, showConfirmButton: false });
        }
    });
});