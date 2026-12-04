<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

if ($_SESSION['account_type'] != 'admin') {
    header("Location: login.php");
    exit();
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Admin Dashboard</h1>

    <p>Welcome to the AI Freelancing Platform Administration Panel!</p>

    <div class="dashboard-container">

        <a href="admin_users.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>Manage Users</h2>
                <p>Manage freelancer, client and user accounts.</p>
            </div>
        </a>

        <a href="admin_skills.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>Manage AI Skills</h2>
                <p>Manage AI skills and categories.</p>
            </div>
        </a>

        <a href="admin_services.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>Manage AI Services</h2>
                <p>Manage available AI services.</p>
            </div>
        </a>

        <a href="admin_projects.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>Monitor Projects</h2>
                <p>View and monitor all projects.</p>
            </div>
        </a>

        <a href="admin_complaints.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>Manage Complaints</h2>
                <p>Review and manage user complaints.</p>
            </div>
        </a>

    </div>

    <a href="logout.php">Logout</a>

</body>
</html>