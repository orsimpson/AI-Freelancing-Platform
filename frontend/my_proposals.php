
<?php
session_start();
require_once 'config/db.php';

// Check Freelancer Login
if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'freelancer') {
    header("Location: login.php");
    exit();
}

$freelancer_id = $_SESSION['user_id'];

// Get Freelancer Proposals
$sql = "SELECT
            proposals.*,
            projects.project_title,
            projects.description
        FROM proposals
        JOIN projects ON proposals.project_id = projects.project_id
        WHERE proposals.freelancer_id = ?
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

    <title>My Proposals</title>

    <link rel="stylesheet" href="style.css">
</head>

<body>

    <h1>My Proposals</h1>

    <p>View all your submitted proposals and their current status.</p>

    <div class="dashboard-container">

        <?php if ($result && $result->num_rows > 0): ?>

            <?php while ($proposal = $result->fetch_assoc()): ?>

                <div class="dashboard-card">

                    <h2>
                        <?php echo htmlspecialchars($proposal['project_title']); ?>
                    </h2>

                    <p>
                        <strong>Proposal Description:</strong>
                        <?php echo htmlspecialchars($proposal['proposal_description']); ?>
                    </p>

                    <p>
                        <strong>Proposed Budget:</strong>
                        LKR <?php echo number_format($proposal['proposed_budget'], 2); ?>
                    </p>

                    <p>
                        <strong>Duration:</strong>
                        <?php echo htmlspecialchars($proposal['duration']); ?> days
                    </p>

                    <p>
                        <strong>Status:</strong>

                        <?php
                        $status = $proposal['status'];
                        echo htmlspecialchars(ucfirst($status));
                        ?>

                    </p>

                </div>

            <?php endwhile; ?>

        <?php else: ?>

            <p>You have not submitted any proposals yet.</p>

        <?php endif; ?>

    </div>

    <br>

    <a href="freelancer_dashboard.php">Back to Dashboard</a>

</body>
</html>
