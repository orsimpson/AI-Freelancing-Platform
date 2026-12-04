<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

if ($_SESSION['account_type'] != 'manager') {
    header("Location: login.php");
    exit();
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manager Dashboard</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Manager Dashboard</h1>

    <p>Welcome to the AI Freelancing Platform Management Panel!</p>

    <div class="dashboard-container">

        <a href="manager_projects.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>Project Reports</h2>
                <p>Monitor project activities and progress.</p>
            </div>
        </a>

        <a href="manager_users.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>User Reports</h2>
                <p>View freelancer and client information.</p>
            </div>
        </a>

        <a href="manager_payments.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>Payment Reports</h2>
                <p>Monitor payment activities.</p>
            </div>
        </a>

    </div>

    <a href="logout.php">Logout</a>

</body>
</html>