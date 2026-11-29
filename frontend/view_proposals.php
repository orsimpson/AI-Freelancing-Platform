
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'client') {
    header("Location: login.php");
    exit();
}

$client_id = $_SESSION['user_id'];

$sql = "SELECT 
            proposals.*,
            projects.project_title,
            users.full_name
        FROM proposals
        JOIN projects ON proposals.project_id = projects.project_id
        JOIN users ON proposals.freelancer_id = users.user_id
        WHERE projects.client_id = ?
        ORDER BY proposals.proposal_id DESC";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $client_id);
$stmt->execute();

$result = $stmt->get_result();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Proposals</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Freelancer Proposals</h1>
    <p>Review proposals submitted for your projects.</p>

    <div class="dashboard-container">

        <?php if ($result && $result->num_rows > 0): ?>

            <?php while ($proposal = $result->fetch_assoc()): ?>

                <div class="dashboard-card">

                    <h2>
                        <?php echo htmlspecialchars($proposal['project_title']); ?>
                    </h2>

                    <p><strong>Freelancer:</strong>
                        <?php echo htmlspecialchars($proposal['full_name']); ?>
                    </p>

                    <p><strong>Description:</strong>
                        <?php echo htmlspecialchars($proposal['proposal_description']); ?>
                    </p>

                    <p><strong>Proposed Budget:</strong>
                        LKR <?php echo number_format($proposal['proposed_budget'], 2); ?>
                    </p>

                    <p><strong>Duration:</strong>
                        <?php echo htmlspecialchars($proposal['duration']); ?> days
                    </p>

                    <p><strong>Status:</strong>
                        <?php echo htmlspecialchars($proposal['status']); ?>
                    </p>

                </div>

            <?php endwhile; ?>

        <?php else: ?>

            <p>No proposals received yet.</p>

        <?php endif; ?>

    </div>

    <a href="client_dashboard.php">Back to Dashboard</a>

</body>
</html>
