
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

        <!-- My Profile -->
        <a href="client_profile.php" class="dashboard-link">
            <div class="dashboard-card">
                <h2>My Profile</h2>
                <p>Manage your client profile and information.</p>
            </div>
        </a>

        <a href="post_project.php" class="dashboard-link">
    <div class="dashboard-card">
        <h2>Post a Project</h2>
        <p>Post your AI project requirements.</p>
    </div>
</a>

        <a href="my_posted_projects.php" class="dashboard-link">
    <div class="dashboard-card">
        <h2>My Posted Projects</h2>
        <p>View and manage your projects.</p>
    </div>
</a>

        <a href="view_proposals.php" class="dashboard-link">
    <div class="dashboard-card">
        <h2>View Proposals</h2>
        <p>Review proposals from freelancers.</p>
    </div>
</a>


        <a href="client_payments.php" class="dashboard-link">
    <div class="dashboard-card">
        <h2>Payments</h2>
        <p>Manage your project payments.</p>
    </div>
</a>
    </div>

    <a href="logout.php">Logout</a>

</body>
</html>
