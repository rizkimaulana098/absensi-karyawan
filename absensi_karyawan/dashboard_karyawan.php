
<?php
session_start();
require_once __DIR__ . '/config/koneksi.php';

if (
    !isset($_SESSION['user_id'], $_SESSION['role']) ||
    $_SESSION['role'] !== 'karyawan'
) {
    header('Location: login.php');
    exit;
}

function h($value) {
    return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
}

if (empty($_SESSION['csrf_foto_profil'])) {
    $_SESSION['csrf_foto_profil'] = bin2hex(random_bytes(32));
}

// Ambil data karyawan berdasarkan akun yang sedang login.
$stmt = $pdo->prepare(
    "SELECT k.id, k.nip, k.nama, k.departemen, k.jabatan, k.foto_profil
     FROM users u
     INNER JOIN karyawan k ON k.id = u.karyawan_id
     WHERE u.id = ? AND u.role = 'karyawan'
     LIMIT 1"
);
$stmt->execute([$_SESSION['user_id']]);
$karyawan = $stmt->fetch();

if (!$karyawan) {
    exit('Data karyawan tidak ditemukan. Hubungi Admin.');
}

$karyawanId = (int)$karyawan['id'];
$pesanFoto = '';
$jenisPesanFoto = 'success';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['aksi'] ?? '') === 'foto_profil') {
    $fotoBaru = null;

    try {
        $token = $_POST['csrf_token'] ?? '';
        if (!is_string($token) || !hash_equals($_SESSION['csrf_foto_profil'], $token)) {
            throw new RuntimeException('Permintaan tidak valid. Muat ulang halaman.');
        }

        if (!isset($_FILES['foto_profil'])) {
            throw new RuntimeException('Pilih foto yang ingin diunggah.');
        }

        $file = $_FILES['foto_profil'];
        if ($file['error'] !== UPLOAD_ERR_OK) {
            $pesanUpload = [
                UPLOAD_ERR_INI_SIZE => 'Ukuran foto melebihi batas upload server.',
                UPLOAD_ERR_FORM_SIZE => 'Ukuran foto terlalu besar.',
                UPLOAD_ERR_PARTIAL => 'Foto hanya terunggah sebagian. Coba lagi.',
                UPLOAD_ERR_NO_FILE => 'Pilih foto yang ingin diunggah.',
            ];
            throw new RuntimeException(
                $pesanUpload[$file['error']] ?? 'Foto gagal diunggah. Coba lagi.'
            );
        }

        if ($file['size'] > 5 * 1024 * 1024) {
            throw new RuntimeException('Ukuran foto maksimal 5 MB.');
        }

        $infoFoto = getimagesize($file['tmp_name']);
        $ekstensiFoto = [
            'image/jpeg' => 'jpg',
            'image/png' => 'png',
            'image/webp' => 'webp',
        ];

        if (!$infoFoto || !isset($ekstensiFoto[$infoFoto['mime']])) {
            throw new RuntimeException('Format foto harus JPG, PNG, atau WEBP.');
        }

        $folderFoto = __DIR__ . '/uploads/foto_karyawan/';
        if (!is_dir($folderFoto) &&
            !mkdir($folderFoto, 0755, true) &&
            !is_dir($folderFoto)) {
            throw new RuntimeException('Folder foto tidak dapat dibuat.');
        }

        $namaFoto = 'profil_' . $karyawanId . '_' .
            bin2hex(random_bytes(16)) . '.' . $ekstensiFoto[$infoFoto['mime']];
        $fotoBaru = 'uploads/foto_karyawan/' . $namaFoto;

        if (!move_uploaded_file($file['tmp_name'], __DIR__ . '/' . $fotoBaru)) {
            $fotoBaru = null;
            throw new RuntimeException('Foto gagal disimpan. Coba lagi.');
        }

        $stmt = $pdo->prepare(
            'UPDATE karyawan SET foto_profil = ? WHERE id = ?'
        );
        $stmt->execute([$fotoBaru, $karyawanId]);

        $fotoLama = $karyawan['foto_profil'];
        $karyawan['foto_profil'] = $fotoBaru;
        $fotoBaru = null;
        $pesanFoto = 'Foto profil berhasil diperbarui.';

        if (
            is_string($fotoLama) &&
            preg_match(
                '#^uploads/foto_karyawan/profil_[0-9]+_[a-f0-9]{32}\.(jpg|png|webp)$#',
                $fotoLama
            ) &&
            is_file(__DIR__ . '/' . $fotoLama) &&
            !unlink(__DIR__ . '/' . $fotoLama)
        ) {
            error_log('Foto profil lama gagal dihapus: ' . $fotoLama);
        }
    } catch (RuntimeException $e) {
        $pesanFoto = $e->getMessage();
        $jenisPesanFoto = 'danger';
    } catch (PDOException $e) {
        if ($fotoBaru !== null && is_file(__DIR__ . '/' . $fotoBaru)) {
            unlink(__DIR__ . '/' . $fotoBaru);
        }
        error_log($e->getMessage());
        $pesanFoto = 'Gagal menyimpan foto profil. Periksa struktur database.';
        $jenisPesanFoto = 'danger';
    }
}

$urlFotoProfil = null;
if (
    is_string($karyawan['foto_profil']) &&
    preg_match(
        '#^uploads/foto_karyawan/profil_[0-9]+_[a-f0-9]{32}\.(jpg|png|webp)$#',
        $karyawan['foto_profil']
    ) &&
    is_file(__DIR__ . '/' . $karyawan['foto_profil'])
) {
    $urlFotoProfil = $karyawan['foto_profil'];
}

// Ambil absensi hari ini.
$stmt = $pdo->prepare(
    "SELECT jam_masuk, jam_pulang, status
     FROM absensi
     WHERE karyawan_id = ? AND tanggal = CURDATE()
     LIMIT 1"
);
$stmt->execute([$karyawanId]);
$absensiHariIni = $stmt->fetch();

// Ambil 10 riwayat absensi terakhir.
$stmt = $pdo->prepare(
    "SELECT tanggal, jam_masuk, jam_pulang, status
     FROM absensi
     WHERE karyawan_id = ?
     ORDER BY tanggal DESC
     LIMIT 10"
);
$stmt->execute([$karyawanId]);
$riwayat = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard Karyawan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <style>
        body { background: #f4f7fb; }
        .main-card { border: 0; border-radius: 16px; }
        .foto-profil {
            width: 128px;
            height: 128px;
            object-fit: cover;
            border-radius: 50%;
            border: 4px solid #e8efff;
        }
        .foto-placeholder {
            width: 128px;
            height: 128px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: #e8efff;
            color: #0d6efd;
            font-size: 56px;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="dashboard_karyawan.php">
            AbsensiKita
        </a>
        <a href="logout.php" class="btn btn-light btn-sm">Logout</a>
    </div>
</nav>

<div class="container py-4">
    <div class="card main-card shadow-sm mb-4">
        <div class="card-body p-4">
            <div class="row align-items-center g-4">
                <div class="col-auto">
                    <?php if ($urlFotoProfil): ?>
                        <img src="<?= h($urlFotoProfil) ?>"
                             class="foto-profil"
                             alt="Foto <?= h($karyawan['nama']) ?>">
                    <?php else: ?>
                        <div class="foto-placeholder" aria-label="Belum ada foto profil">
                            <span aria-hidden="true">👤</span>
                        </div>
                    <?php endif; ?>
                </div>
                <div class="col">
                    <p class="text-secondary mb-1">Dashboard Karyawan</p>
                    <h3 class="fw-bold">
                        Halo, <?= h($karyawan['nama']) ?>!
                    </h3>
                    <p class="mb-1">NIP: <?= h($karyawan['nip']) ?></p>
                    <p class="mb-1">
                        Departemen: <?= h($karyawan['departemen']) ?>
                    </p>
                    <p class="mb-0">
                        Jabatan: <?= h($karyawan['jabatan']) ?>
                    </p>
                </div>
            </div>

            <?php if ($pesanFoto !== ''): ?>
                <div class="alert alert-<?= h($jenisPesanFoto) ?> mt-4 mb-0">
                    <?= h($pesanFoto) ?>
                </div>
            <?php endif; ?>

            <form method="POST" enctype="multipart/form-data" class="mt-4">
                <input type="hidden" name="aksi" value="foto_profil">
                <input type="hidden" name="csrf_token"
                       value="<?= h($_SESSION['csrf_foto_profil']) ?>">
                <label for="foto_profil" class="form-label fw-semibold">
                    Foto Profil
                </label>
                <div class="d-flex flex-wrap gap-2 align-items-center">
                    <input type="file" name="foto_profil" id="foto_profil"
                           class="form-control" accept="image/jpeg,image/png,image/webp"
                           required style="max-width: 360px">
                    <button type="submit" class="btn btn-primary">
                        Simpan Foto
                    </button>
                </div>
                <div class="form-text">Format JPG, PNG, atau WEBP. Maksimal 5 MB.</div>
            </form>
        </div>
    </div>

    <div class="card main-card shadow-sm mb-4">
        <div class="card-body p-4">
            <h5 class="fw-bold">Absensi Hari Ini</h5>
            <p class="text-secondary">
                <?= h(date('d-m-Y')) ?>
            </p>

            <?php if (!$absensiHariIni): ?>
                <p>Jam masuk belum tercatat.</p>
                <p>Jam pulang belum tercatat.</p>
            <?php else: ?>
                <p>
                    Jam masuk:
                    <strong>
                        <?= h($absensiHariIni['jam_masuk'] ?? '-') ?>
                    </strong>
                </p>
                <p>
                    Jam pulang:
                    <strong>
                        <?= h($absensiHariIni['jam_pulang'] ?? '-') ?>
                    </strong>
                </p>
                <p>
                    Status:
                    <span class="badge text-bg-primary">
                        <?= h($absensiHariIni['status']) ?>
                    </span>
                </p>
            <?php endif; ?>

            <a href="absensi_karyawan.php" class="btn btn-success">
                Buka Absensi Saya
            </a>
            <a href="pengajuan_izin.php" class="btn btn-outline-primary">
    📝 Pengajuan Izin dan Cuti
</a>
        </div>
    </div>

    <div class="card main-card shadow-sm">
        <div class="card-body p-4">
            <h5 class="fw-bold mb-3">Riwayat Absensi Saya</h5>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>Tanggal</th>
                        <th>Jam Masuk</th>
                        <th>Jam Pulang</th>
                        <th>Status</th>
                    </tr>
                    </thead>
                    <tbody>
                    <?php if (!$riwayat): ?>
                        <tr>
                            <td colspan="4" class="text-center text-secondary">
                                Belum ada riwayat absensi.
                            </td>
                        </tr>
                    <?php else: ?>
                        <?php foreach ($riwayat as $r): ?>
                            <tr>
                                <td><?= h($r['tanggal']) ?></td>
                                <td><?= h($r['jam_masuk'] ?? '-') ?></td>
                                <td><?= h($r['jam_pulang'] ?? '-') ?></td>
                                <td><?= h($r['status']) ?></td>
                            </tr>
                        <?php endforeach; ?>
                    <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
