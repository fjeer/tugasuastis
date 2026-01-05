<?php

require_once 'koneksi.php';

header('Content-Type: application/json');

$sql = "SELECT * FROM setor";
$result = $conn->query($sql);
$data = $result->fetch_all(MYSQLI_ASSOC);

if (!$data) {
    http_response_code(200);
    echo json_encode([
        'status' => true,
        'message' => 'tidak ada data ditemukan.',
        'data' => $data
    ]);
    exit;
}

http_response_code(200);
echo json_encode([
    'status' => true,
    'message' => 'data berhasil ditampilkan',
    'data' => $data
]);