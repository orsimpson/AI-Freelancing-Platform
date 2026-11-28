
<?php
require_once 'config/db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $full_name = trim($_POST['full_name']);
    $email = trim($_POST['email']);
    $account_type = $_POST['account_type'];
    $password = $_POST['password'];
    $confirm_password = $_POST['confirm_password'];

    if ($password !== $confirm_password) {
        die("Passwords do not match!");
    }

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        die("Invalid email address!");
    }

    if (!in_array($account_type, ['freelancer', 'client'])) {
        die("Invalid account type!");
    }

    $hashed_password = password_hash($password, PASSWORD_DEFAULT);

    $stmt = $conn->prepare(
        "INSERT INTO users (full_name, email, account_type, password)
         VALUES (?, ?, ?, ?)"
    );

    $stmt->bind_param(
        "ssss",
        $full_name,
        $email,
        $account_type,
        $hashed_password
    );

    if ($stmt->execute()) {
        echo "Registration successful!";
    } else {
        if ($stmt->errno == 1062) {
            echo "This email is already registered!";
        } else {
            echo "Registration failed!";
        }
    }

    $stmt->close();
}
?>
