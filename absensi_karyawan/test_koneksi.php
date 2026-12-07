
<?php
echo "FILE TES BERJALAN<br>";

$host = "sql203.infinityfree.com";
$dbname = "if0_43219125_absensi_karyawan";
$username = "if0_43219125";
$password = "absensiwanwan";

try {
    $pdo = new PDO(
        "mysql:host=$host;port=3306;dbname=$dbname;charset=utf8mb4",
        $username,
        $password,
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
    );

    echo "BERHASIL: Database tersambung.";

} catch (PDOException $e) {
    echo "KONEKSI GAGAL: ";
    echo htmlspecialchars($e->getMessage(), ENT_QUOTES, "UTF-8");
}
