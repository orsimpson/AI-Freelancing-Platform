
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'client') {
    header("Location: login.php");
    exit();
}

$user_id = $_SESSION['user_id'];
$message = "";

// Update Client Profile
if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $full_name = trim($_POST['full_name']);
    $email = trim($_POST['email']);

    if (empty($full_name) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = "Please enter a valid name and email!";
    } else {

        $update = $conn->prepare(
            "UPDATE users SET full_name = ?, email = ? WHERE user_id = ?"
        );

        $update->bind_param("ssi", $full_name, $email, $user_id);

        if ($update->execute()) {
            $_SESSION['full_name'] = $full_name;
            $_SESSION['email'] = $email;
            $message = "Profile updated successfully!";
        } else {
            $message = "Unable to update profile. Please check your email!";
        }

        $update->close();
    }
}

// Get Client Details
$stmt = $conn->prepare(
    "SELECT full_name, email, account_type, created_at
     FROM users WHERE user_id = ?"
);

$stmt->bind_param("i", $user_id);
$stmt->execute();

$user = $stmt->get_result()->fetch_assoc();
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Client Profile</title>
    <link rel="stylesheet" href="style.css">
</head>

<body class="profile-page">

    <h1>My Client Profile</h1>
    <p>View and update your personal information.</p>

    <div class="dashboard-container">

        <div class="dashboard-card">

            <?php if (!empty($message)): ?>
                <p style="color: green; font-weight: bold;">
                    <?php echo htmlspecialchars($message); ?>
                </p>
            <?php endif; ?>

            <form method="POST">

                <label>Full Name</label>
                <input
                    type="text"
                    name="full_name"
                    value="<?php echo htmlspecialchars($user['full_name']); ?>"
                    required
                >

                <br><br>

                <label>Email Address</label>
                <input
                    type="email"
                    name="email"
                    value="<?php echo htmlspecialchars($user['email']); ?>"
                    required
                >

                <br><br>

                <p>
                    <strong>Account Type:</strong>
                    <?php echo htmlspecialchars($user['account_type']); ?>
                </p>

                <p>
                    <strong>Joined Date:</strong>
                    <?php echo htmlspecialchars($user['created_at']); ?>
                </p>

                <button type="submit">Update Profile</button>

            </form>

        </div>

    </div>

    <br>

    <a href="client_dashboard.php">Back to Dashboard</a>

</body>
</html>
