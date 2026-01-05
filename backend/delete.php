<?php 

require_once 'koneksi.php';

header('Content-Type: application/json');

$input = json_decode(file_get_contents("php://input"), true);

$id = $input['id'] ?? '';

if (!$id) {
    http_response_code(422);
    echo json_encode([
        'status' => false,
        'message' => 'ID tidak ditemukan'
    ]);
    exit;
}

$sql = "DELETE FROM setor WHERE id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param('i',$id);

if($stmt->execute()) {
    http_response_code(200);
    echo json_encode([
        'status' => true,
        'message' => 'Berhasil menghapus data.'
    ]);
} else {
    http_response_code(500);
    echo json_encode([
        'status' => false,
        'message' => "Gagal menghapus data."
    ]);
}