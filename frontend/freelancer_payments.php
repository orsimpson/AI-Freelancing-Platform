
<?php
session_start();
require_once "config/db.php";

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

if ($_SESSION['account_type'] != 'freelancer') {
    header("Location: client_dashboard.php");
    exit();
}

$freelancer_id = $_SESSION['user_id'];

$sql = "SELECT payments.*, projects.project_title
        FROM payments
        JOIN projects ON payments.project_id = projects.project_id
        JOIN proposals ON proposals.project_id = projects.project_id
        WHERE proposals.freelancer_id = ?
        AND proposals.status = 'accepted'
        ORDER BY payments.payment_id DESC";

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
    <title>Freelancer Payments</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>My Payments</h1>
    <p>View payments related to your accepted projects.</p>

    <div class="dashboard-container">

        <?php if ($result->num_rows > 0): ?>

            <?php while ($payment = $result->fetch_assoc()): ?>

                <div class="dashboard-card">

                    <h2><?php echo htmlspecialchars($payment['project_title']); ?></h2>

                    <p>
                        <strong>Payment ID:</strong>
                        <?php echo htmlspecialchars($payment['payment_id']); ?>
                    </p>

                    <p>
                        <strong>Amount:</strong>
                        <?php echo htmlspecialchars($payment['amount']); ?>
                    </p>

                    <p>
                        <strong>Payment Method:</strong>
                        <?php echo htmlspecialchars($payment['payment_method'] ?? 'Not specified'); ?>
                    </p>

                    <p>
                        <strong>Status:</strong>
                        <?php echo htmlspecialchars($payment['payment_status']); ?>
                    </p>

                </div>

            <?php endwhile; ?>

        <?php else: ?>

            <p>No payment records found yet.</p>

        <?php endif; ?>

    </div>

    <br>

    <a href="freelancer_dashboard.php">Back to Dashboard</a>

</body>
</html>

<?php
$stmt->close();
$conn->close();
?>
