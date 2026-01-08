<?php
include 'koneksi.php';

if (isset($_GET['id'])) {
    $id = $_GET['id'];
    $sql = "DELETE FROM buku WHERE id = $id";

    if (mysqli_query($conn, $sql)) {
        echo "<script>
        alert('Jadwal Berhasil dihapus');
        window.location.href = 'dashboard.php'; // redirect jika diperlukan
        </script>";
    } else {
        echo "<script>
        alert('Gagal menghapus Jadwal');
        window.location.href = 'dashboard.php'; // redirect jika diperlukan
        </script>";
    }
}
