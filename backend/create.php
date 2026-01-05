<?php 

require_once 'koneksi.php';

header('Content-Type: application/json');

$input = json_decode(file_get_contents("php://input"), true);

if (!$input) {
    http_response_code(422);
    echo json_encode([
        'status' => false,
        'message' => 'Data input tidak ditemukan'
    ]);
    exit;
}

$nasabah = $input['nama_nasabah'] ?? null;
$petugas = $input['nama_petugas'] ?? null;
$jenis = $input['jenis_sampah'] ?? null;
$kategori = $input['kategori_sampah'] ?? null;
$berat = $input['berat_sampah'] ?? null;
$tgl = $input['tanggal_setor'] ?? null;

if (!$nasabah || !$petugas || !$jenis || !$kategori || !$berat || !$tgl) {
    http_response_code(422);
    echo json_encode([
        'status' => false,
        'message' => 'semua field harus diisi'
    ]);
    exit;
}

$sql = "INSERT INTO setor (nama_nasabah, nama_petugas, jenis_sampah, kategori_sampah, berat_sampah, tanggal_setor) VALUES (?,?,?,?,?,?)";
$stmt = $conn->prepare($sql);

$stmt->bind_param(
    "ssssds",
    $nasabah,
    $petugas,
    $jenis,
    $kategori,
    $berat,
    $tgl
);

if($stmt->execute()) {
    http_response_code(201);
    echo json_encode([
        'status' => true,
        'message' => 'berhasil menambahkan data baru'
    ]);
} else {
    http_response_code(500);
    echo json_encode([
        'status' => true,
        'message' => 'Gagal menambahkan data.'
    ]);
}

