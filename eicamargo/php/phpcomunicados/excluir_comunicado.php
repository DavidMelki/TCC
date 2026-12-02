<?php
header('Content-Type: application/json; charset=utf-8');

include_once '../sessao.php';
include_once '../conexao.php';
include_once '../moderador.php';

try {
    $usuarioId = (int)($_SESSION['usuario_id'] ?? 0);
    $id        = (int)($_POST['id'] ?? 0);

    if ($id <= 0) {
        echo json_encode(['status' => 'error', 'message' => 'Comunicado inválido.']);
        exit;
    }

    $stmt = $pdo->prepare("SELECT usuario_id FROM comunicados WHERE id = :id");
    $stmt->execute([':id' => $id]);
    $autorId = $stmt->fetchColumn();

    if ($autorId === false) {
        echo json_encode(['status' => 'error', 'message' => 'Comunicado não encontrado.']);
        exit;
    }

    // Pode apagar: diretor/coordenador (moderação) ou o próprio autor
    $permitido = ehModerador($pdo, $usuarioId) || ((int)$autorId === $usuarioId);

    if (!$permitido) {
        echo json_encode(['status' => 'error', 'message' => 'Você não tem permissão para apagar este comunicado.']);
        exit;
    }

    $del = $pdo->prepare("DELETE FROM comunicados WHERE id = :id");
    $del->execute([':id' => $id]);

    echo json_encode(['status' => 'success', 'message' => 'Comunicado apagado.']);

} catch (Exception $e) {
    echo json_encode(['status' => 'error', 'message' => 'Erro ao apagar: ' . $e->getMessage()]);
}
?>