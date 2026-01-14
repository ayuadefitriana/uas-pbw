<?php
// Memulai session atau melanjutkan session yang sudah ada
session_start();

// Menyertakan code dari file koneksi
include "koneksi.php";

// Inisialisasi variabel agar tidak muncul error "Undefined variable"
$pesan = "";
$warna = "";

// Check jika sudah ada user yang login arahkan ke halaman admin
if (isset($_SESSION['username'])) {
    header("location:admin.php");
    exit;
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Mengambil input sesuai dengan atribut 'name' pada form HTML
    $username = $_POST['username'];

    // Menggunakan fungsi enkripsi md5 supaya sama dengan password yang tersimpan di database
    $password = md5($_POST['password']);

    // Prepared statement untuk keamanan dari SQL Injection
    $stmt = $conn->prepare("SELECT username FROM user WHERE username=? AND password=?");

    // Parameter binding: username string (s) dan password string (s)
    $stmt->bind_param("ss", $username, $password);

    // Eksekusi statement
    $stmt->execute();

    // Menampung hasil eksekusi
    $hasil = $stmt->get_result();

    // Mengambil baris hasil sebagai array asosiatif
    $row = $hasil->fetch_array(MYSQLI_ASSOC);

    // Check apakah ada baris hasil data user yang cocok
    if (!empty($row)) {
        // Jika ada, simpan variable username pada session
        $_SESSION['username'] = $row['username'];

        // Mengalihkan ke halaman admin
        header("location:admin.php");
        exit;
    } else {
        // Jika gagal, isi variabel pesan untuk ditampilkan di bawah form
        $pesan = "Username atau Password salah!";
        $warna = "bg-danger text-white";
    }

    // Menutup koneksi database
    $stmt->close();
    $conn->close();
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login | My Daily Journal</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>

<body class="bg-danger-subtle">

    <div class="container mt-5 pt-5">
        <div class="row">
            <div class="col-12 col-sm-8 col-md-6 m-auto">
                <div class="card border-0 shadow rounded-5">
                    <div class="card-body">
                        <div class="text-center mb-3">
                            <i class="bi bi-person-circle h1 display-4"></i>
                            <p>My Daily Journal</p>
                            <hr />
                        </div>

                        <form action="" method="post">
                            <input type="text" name="username" class="form-control my-4 py-2 rounded-4" placeholder="Username" required />
                            <input type="password" name="password" class="form-control my-4 py-2 rounded-4" placeholder="Password" required />
                            <div class="text-center my-3 d-grid">
                                <button class="btn btn-danger rounded-4">Login</button>
                            </div>
                        </form>

                        <?php if ($pesan != "") : ?>
                            <div class="card shadow mt-4 rounded-4 <?= $warna ?>">
                                <div class="card-body text-center">
                                    <strong><?= $pesan ?></strong>
                                </div>
                            </div>
                        <?php endif; ?>

                    </div>
                </div>
            </div>
        </div>
    </div>

</body>

</html>