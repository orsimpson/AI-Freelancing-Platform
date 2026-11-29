<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'freelancer') {
    header("Location: login.php");
    exit();
}

$project_id = isset($_GET['project_id']) ? (int)$_GET['project_id'] : 0;

$stmt = $conn->prepare(
    "SELECT project_title, description, budget
     FROM projects
     WHERE project_id = ? AND status = 'open'"
);

$stmt->bind_param("i", $project_id);
$stmt->execute();

$project = $stmt->get_result()->fetch_assoc();

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST" && $project) {

    $proposal_description = trim($_POST['proposal_description']);
    $proposed_budget = (float) $_POST['proposed_budget'];
    $duration = (int) $_POST['duration'];
    $freelancer_id = (int) $_SESSION['user_id'];

    if ($proposed_budget <= 0 || $duration <= 0 || empty($proposal_description)) {
        $message = "Please enter valid proposal details!";
    } else {

        $insert = $conn->prepare(
            "INSERT INTO proposals
            (project_id, freelancer_id, proposal_description, proposed_budget, duration)
            VALUES (?, ?, ?, ?, ?)"
        );

        $insert->bind_param(
            "iisdi",
            $project_id,
            $freelancer_id,
            $proposal_description,
            $proposed_budget,
            $duration
        );

        if ($insert->execute()) {
            $message = "Proposal submitted successfully!";
        } else {
            $message = "Failed to submit proposal!";
        }

        $insert->close();
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Proposal</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1>Submit Your Proposal</h1>
    <?php if (!empty($message)): ?>
    <p style="color: green; font-weight: bold;">
        <?php echo htmlspecialchars($message); ?>
    </p>
<?php endif; ?>
    <div class="project-form-container">

        <?php if ($project): ?>

            <h2><?php echo htmlspecialchars($project['project_title']); ?></h2>

            <p><?php echo htmlspecialchars($project['description']); ?></p>

            <p>
                <strong>Client Budget:</strong>
                LKR <?php echo number_format($project['budget'], 2); ?>
            </p>

            <form action="submit_proposal.php?project_id=<?php echo $project_id; ?>" method="POST">

                <input type="hidden" name="project_id"
                       value="<?php echo $project_id; ?>">

                <label>Proposal Description</label>
                <textarea name="proposal_description"
                          placeholder="Explain your experience and how you will complete this project..."
                          required></textarea>

                <label>Your Proposed Budget (LKR)</label>
                <input type="number" name="proposed_budget"
                       min="1" step="0.01"
                       placeholder="Enter your proposed budget" required>

                <label>Estimated Duration (Days)</label>
                <input type="number" name="duration"
                       min="1" placeholder="Enter number of days" required>

                <button type="submit">Submit Proposal</button>

            </form>

        <?php else: ?>

            <p>Project not found or no longer available.</p>

        <?php endif; ?>

        <a href="available_projects.php">Back to Projects</a>

    </div>

</body>
</html>