    <?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'freelancer') {
    header("Location: login.php");
    exit();
}

$sql = "SELECT projects.*, users.full_name
        FROM projects
        JOIN users ON projects.client_id = users.user_id
        WHERE projects.status = 'open'
        ORDER BY projects.created_at DESC";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Available Projects</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Available AI Projects</h1>
    <p>Explore projects and find your next opportunity.</p>

    <div class="dashboard-container">

        <?php if ($result && $result->num_rows > 0): ?>

            <?php while ($project = $result->fetch_assoc()): ?>

                <div class="dashboard-card">

                    <h2>
                        <?php echo htmlspecialchars($project['project_title']); ?>
                    </h2>

                    <p>
                        <?php echo htmlspecialchars($project['description']); ?>
                    </p>

                    <p>
                        <strong>Required Skills:</strong>
                        <?php echo htmlspecialchars($project['required_skills'] ?? 'Not specified'); ?>
                    </p>

                    <p>
                        <strong>Budget:</strong>
                        LKR <?php echo number_format($project['budget'], 2); ?>
                    </p>

                    <p>
                        <strong>Deadline:</strong>
                        <?php echo htmlspecialchars($project['deadline']); ?>
                    </p>

                    <a href="submit_proposal.php?project_id=<?php echo $project['project_id']; ?>">
    <button type="button">Submit Proposal</button>
</a>

                </div>

            <?php endwhile; ?>

        <?php else: ?>

            <p>No projects are currently available.</p>

        <?php endif; ?>

    </div>

    <a href="freelancer_dashboard.php">Back to Dashboard</a>

</body>
</html>    