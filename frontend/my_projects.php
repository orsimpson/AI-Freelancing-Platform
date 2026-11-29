
<?php
session_start();
require_once 'config/db.php';

// Check Freelancer Login
if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'freelancer') {
    header("Location: login.php");
    exit();
}

$freelancer_id = $_SESSION['user_id'];

// Get Accepted Projects
$sql = "SELECT
            projects.*,
            proposals.status AS proposal_status
        FROM proposals
        JOIN projects ON proposals.project_id = projects.project_id
        WHERE proposals.freelancer_id = ?
        AND proposals.status = 'accepted'
        ORDER BY proposals.proposal_id DESC";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $freelancer_id);
$stmt->execute();

$result = $stmt->get_result();
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Projects</title>

    <link rel="stylesheet" href="style.css">
</head>

<body>

    <h1>My Projects</h1>

    <p>View your accepted projects and track their progress.</p>

    <div class="dashboard-container">

        <?php if ($result && $result->num_rows > 0): ?>

            <?php while ($project = $result->fetch_assoc()): ?>

                <div class="dashboard-card">

                    <h2>
                        <?php echo htmlspecialchars($project['project_title']); ?>
                    </h2>

                    <p>
                        <strong>Description:</strong>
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

                    <p>
                        <strong>Project Status:</strong>
                        <?php echo htmlspecialchars($project['status']); ?>
                    </p>

                    <p>
                        <strong>Proposal Status:</strong>
                        Accepted
                    </p>

                </div>

            <?php endwhile; ?>

        <?php else: ?>

            <p>You don't have any accepted projects yet.</p>

        <?php endif; ?>

    </div>

    <br>

    <a href="freelancer_dashboard.php">Back to Dashboard</a>

</body>
</html>
