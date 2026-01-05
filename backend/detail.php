<?php 

require_once 'koneksi.php';

header('Content-Type: application/json');

$id = $_GET['id'] ?? null;

if (!$id) {
    http_response_code(422);
    echo json_encode([
        'status' => false,
        'message' => 'ID tidak ditemukan'
    ]);
    exit;
}

$sql = "SELECT * FROM setor WHERE id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param('i',$id);
$stmt->execute();

$result = $stmt->get_result();
$data = $result->fetch_assoc();

if ($data) {
    http_response_code(200);
    echo json_encode([
        'status' => true,
        'message' => 'Data ditemukan.',
        'data' => $data
    ]);
} else {
    http_response_code(404);
    echo json_encode([
        'status' => false,
        'message' => 'Data tidak ditemukan.',
        'data' => null
    ]);
}