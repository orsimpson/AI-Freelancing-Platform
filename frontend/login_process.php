
<?php
session_start();
require_once 'config/db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $email = trim($_POST['email']);
    $password = $_POST['password'];

    $stmt = $conn->prepare(
        "SELECT user_id, full_name, email, password, account_type
         FROM users WHERE email = ?"
    );

    $stmt->bind_param("s", $email);
    $stmt->execute();

    $result = $stmt->get_result();

    if ($result->num_rows == 1) {

        $user = $result->fetch_assoc();

        if (password_verify($password, $user['password'])) {

            $_SESSION['user_id'] = $user['user_id'];
            $_SESSION['full_name'] = $user['full_name'];
            $_SESSION['email'] = $user['email'];
            $_SESSION['account_type'] = $user['account_type'];
if ($user['account_type'] == 'freelancer') {
    header("Location: freelancer_dashboard.php");
} else {
    header("Location: client_dashboard.php");
}

exit();
        } else {
            echo "Incorrect password!";
        }

    } else {
        echo "Email not registered!";
    }

    $stmt->close();
}
?>
