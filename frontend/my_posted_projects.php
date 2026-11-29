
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

$sql = "SELECT * FROM projects WHERE client_id = ? ORDER BY project_id DESC";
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
    <title>My Posted Projects</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>My Posted Projects</h1>
    <p>View all the projects you have posted.</p>

    <div class="dashboard-container">

        <?php if ($result->num_rows > 0): ?>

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
                        <?php echo htmlspecialchars($project['required_skills']); ?>
                    </p>

                    <p>
                        <strong>Budget:</strong>
                        <?php echo htmlspecialchars($project['budget']); ?>
                    </p>

                    <p>
                        <strong>Deadline:</strong>
                        <?php echo htmlspecialchars($project['deadline']); ?>
                    </p>

                    <p>
                        <strong>Status:</strong>
                        <?php echo htmlspecialchars($project['status']); ?>
                    </p>

                </div>

            <?php endwhile; ?>

        <?php else: ?>

            <p>You haven't posted any projects yet.</p>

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
