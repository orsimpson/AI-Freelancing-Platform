<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

if ($_SESSION['account_type'] != 'client') {
    header("Location: freelancer_dashboard.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Client Dashboard</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Client Dashboard</h1>

    <p>Welcome to your AI Freelancing workspace!</p>

    <div class="dashboard-container">

        <div class="dashboard-card">
            <h2>My Profile</h2>
            <p>Manage your client profile and information.</p>
        </div>

        <div class="dashboard-card">
            <h2>Post a Project</h2>
            <p>Post your AI project requirements.</p>
        </div>

        <div class="dashboard-card">
            <h2>My Posted Projects</h2>
            <p>View and manage your projects.</p>
        </div>

       <div class="dashboard-card">
    <h2>View Proposals</h2>
    <p>Review proposals from freelancers.</p>
    <a href="view_proposals.php">View Proposals</a>
</div>

        <div class="dashboard-card">
            <h2>Payments</h2>
            <p>Manage your project payments.</p>
        </div>

    </div>

    <a href="logout.php">Logout</a>

</body>
</html>