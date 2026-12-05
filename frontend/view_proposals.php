
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'client') {
    header("Location: login.php");
    exit();
}

$client_id = $_SESSION['user_id'];
$message = "";

// Accept or Reject Proposal
if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $proposal_id = isset($_POST['proposal_id']) ? (int) $_POST['proposal_id'] : 0;
    $action = $_POST['action'] ?? '';

    
if ($proposal_id > 0 && in_array($action, ['accepted', 'rejected'])) {

    if ($action === 'accepted') {
        $call = $conn->prepare("CALL accept_proposal(?, ?)");
        $call->bind_param("ii", $proposal_id, $client_id);

        try {
            $call->execute();
            $message = "Proposal accepted and project assigned!";
        } catch (mysqli_sql_exception $e) {
            $message = "Unable to accept this proposal. Please try again.";
        }

        $call->close();

    } else {
        $update = $conn->prepare(
            "UPDATE proposals p
             JOIN projects pr ON p.project_id = pr.project_id
             SET p.status = 'rejected'
             WHERE p.proposal_id = ?
             AND pr.client_id = ?
             AND p.status = 'pending'"
        );

        $update->bind_param("ii", $proposal_id, $client_id);

        if ($update->execute() && $update->affected_rows > 0) {
            $message = "Proposal rejected.";
        } else {
            $message = "Unable to reject this proposal.";
        }

        $update->close();
    }

} else {
    $message = "Invalid proposal request!";
}

}
// Get Proposals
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

    <!-- Success or Error Message -->
    <?php if (!empty($message)): ?>

        <p style="color: green; font-weight: bold;">
            <?php echo htmlspecialchars($message); ?>
        </p>

    <?php endif; ?>


    <div class="dashboard-container">

        <?php if ($result && $result->num_rows > 0): ?>

            <?php while ($proposal = $result->fetch_assoc()): ?>

                <div class="dashboard-card">

                    <h2>
                        <?php echo htmlspecialchars($proposal['project_title']); ?>
                    </h2>

                    <p>
                        <strong>Freelancer:</strong>
                        <?php echo htmlspecialchars($proposal['full_name']); ?>
                    </p>

                    <p>
                        <strong>Description:</strong>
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
                        <?php echo htmlspecialchars($proposal['status']); ?>
                    </p>


                    <!-- Accept and Reject Buttons -->

                    <?php if ($proposal['status'] == 'pending'): ?>

                        <form method="POST" action="view_proposals.php">

                            <input
                                type="hidden"
                                name="proposal_id"
                                value="<?php echo $proposal['proposal_id']; ?>"
                            >

                            <button
                                type="submit"
                                name="action"
                                value="accepted"
                            >
                                Accept
                            </button>

                            <button
                                type="submit"
                                name="action"
                                value="rejected"
                            >
                                Reject
                            </button>

                        </form>

                    <?php endif; ?>

                </div>

            <?php endwhile; ?>

        <?php else: ?>

            <p>No proposals received yet.</p>

        <?php endif; ?>

    </div>

    <br>

    <a href="client_dashboard.php">Back to Dashboard</a>

</body>
</html>
