<?php
session_start();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Freelancer Dashboard</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Freelancer Dashboard</h1>
    <p>Welcome to your AI Freelancing workspace!</p>

    <div class="dashboard-container">

        <div class="dashboard-card">
            <h2>My Profile</h2>
            <p>Manage your freelancer profile.</p>
        </div>

        <div class="dashboard-card">
            <h2>Available Projects</h2>
            <p>Explore AI projects and find opportunities.</p>
        </div>

        <div class="dashboard-card">
            <h2>My Proposals</h2>
            <p>View and manage your submitted proposals.</p>
        </div>

        <div class="dashboard-card">
            <h2>My Projects</h2>
            <p>Track your ongoing projects.</p>
        </div>

        <div class="dashboard-card">
            <h2>Payments</h2>
            <p>View your payment details.</p>
        </div>

    </div>

    <a href="logout.php">Logout</a>

</body>
</html>