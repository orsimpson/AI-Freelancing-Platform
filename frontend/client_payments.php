
<?php
session_start();
require_once "config/db.php";

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

if ($_SESSION['account_type'] != 'client') {
    header("Location: freelancer_dashboard.php");
    exit();
}

$client_id = $_SESSION['user_id'];

// Get payments related to this client's projects
$sql = "SELECT * FROM payments 
        WHERE project_id IN (
            SELECT project_id FROM projects WHERE client_id = ?
        )
        ORDER BY payment_id DESC";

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
    <title>Client Payments</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>My Payments</h1>
    <p>View payments related to your posted projects.</p>

    <div class="dashboard-container">

        <?php if ($result->num_rows > 0): ?>

            <?php while ($payment = $result->fetch_assoc()): ?>

                <div class="dashboard-card">

                    <h2>Payment #<?php echo $payment['payment_id']; ?></h2>

                    <p>
                        <strong>Project ID:</strong>
                        <?php echo htmlspecialchars($payment['project_id']); ?>
                    </p>

                    <p>
                        <strong>Amount:</strong>
                        <?php echo htmlspecialchars($payment['amount']); ?>
                    </p>

                    <p>
                        <strong>Payment Method:</strong>
                        <?php echo htmlspecialchars($payment['payment_method']); ?>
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

    <a href="client_dashboard.php">Back to Dashboard</a>

</body>
</html>

<?php
$stmt->close();
$conn->close();
?>
