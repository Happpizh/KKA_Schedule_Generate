<?php
require 'vendor/autoload.php'; // Pastikan path ini sesuai dengan lokasi Composer

use Dompdf\Dompdf;

if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_FILES['file_jadwal'])) {

    // Menyimpan file yang di-upload
    $target_file = "uploads/" . basename($_FILES['file_jadwal']['name']);
    move_uploaded_file($_FILES['file_jadwal']['tmp_name'], $target_file);

    // Mengambil preferensi dosen dan jam dari form
    $dosen_constraints = isset($_POST['dosen_constraints']) ? $_POST['dosen_constraints'] : '';
    $time_constraints = isset($_POST['time_constraints']) ? $_POST['time_constraints'] : '';

    // Menyusun perintah untuk menjalankan skrip Python
    $command = escapeshellcmd("python c:/xampp/htdocs/campustime/jadwal.py " . escapeshellarg($target_file) . " " . escapeshellarg($dosen_constraints) . " " . escapeshellarg($time_constraints));
    $output = shell_exec($command);

    // Mengonversi hasil JSON dari Python
    $jadwal = json_decode($output, true);

    // Mulai menangkap output HTML
    ob_start();

    echo "<h2>Jadwal yang Dihasilkan</h2>";

    if (isset($jadwal['error'])) {
        echo "<p>" . htmlspecialchars($jadwal['error']) . "</p>";
    } else {
        $solusi_count = 1;

        foreach ($jadwal as $solusi) {
            echo "<h3>Solusi $solusi_count</h3>";
            echo "<table border='1' cellpadding='5' cellspacing='0'>";
            echo "<thead>
                <tr>
                    <th>Matkul</th>
                    <th>Kelas</th>
                    <th>Hari</th>
                    <th>Jam</th>
                    <th>Dosen</th>
                </tr>
              </thead><tbody>";

            foreach ($solusi as $item) {
                echo "<tr>
                    <td>" . htmlspecialchars($item['Matkul']) . "</td>
                    <td>" . htmlspecialchars($item['Kelas']) . "</td>
                    <td>" . htmlspecialchars($item['Hari']) . "</td>
                    <td>" . htmlspecialchars($item['Jam']) . "</td>
                    <td>" . htmlspecialchars($item['Dosen']) . "</td>
                  </tr>";
            }

            echo "</tbody></table>";
            $solusi_count++;
            echo "<hr>";
        }
    }

    // Simpan output HTML
    $html = ob_get_clean();

    // Inisialisasi DOMPDF
    $dompdf = new Dompdf();

    // Muat HTML ke DOMPDF
    $dompdf->loadHtml($html);

    // Set ukuran dan orientasi halaman PDF
    $dompdf->setPaper('A4', 'portrait');

    // Render HTML ke PDF
    $dompdf->render();

    // Beri nama file dan unduh
    $dompdf->stream("jadwal.pdf", ["Attachment" => true]); // Attachment true untuk download otomatis
    exit;
}
