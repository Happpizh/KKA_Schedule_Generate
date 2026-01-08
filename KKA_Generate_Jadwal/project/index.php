<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Upload Jadwal</title>
</head>
<body>
    <h1>Upload Jadwal dan Preferensi</h1>
    <form action="process.php" method="post" enctype="multipart/form-data">
        Pilih file jadwal:
        <input type="file" name="file_jadwal" accept=".xlsx,.json"><br><br>

        Preferensi Dosen (kosongkan jika tidak ada):
        <input type="text" name="dosen_constraints" placeholder="Masukkan dosen yang ingin dihindari"><br><br>

        Preferensi Jam (kosongkan jika tidak ada):
        <input type="text" name="time_constraints" placeholder="Masukkan jam yang ingin dihindari (HH:MM-HH:MM)"><br><br>

        <input type="submit" value="Upload">
    </form>
</body>
</html>
