
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'client') {
    header("Location: login.php");
    exit();
}

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $client_id = $_SESSION['user_id'];
    $project_title = trim($_POST['project_title']);
    $description = trim($_POST['description']);
    $required_skills = trim($_POST['required_skills']);
    $budget = $_POST['budget'];
    $deadline = $_POST['deadline'];

    $stmt = $conn->prepare(
        "INSERT INTO projects
        (client_id, project_title, description, required_skills, budget, deadline)
        VALUES (?, ?, ?, ?, ?, ?)"
    );

    $stmt->bind_param(
        "isssds",
        $client_id,
        $project_title,
        $description,
        $required_skills,
        $budget,
        $deadline
    );

    if ($stmt->execute()) {
        $message = "Project posted successfully!";
    } else {
        $message = "Something went wrong. Please try again.";
    }

    $stmt->close();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post a Project</title>
    <link rel="stylesheet" href="style.css">
</head>
<body class="post-project-page">

    <h1>Post Your AI Project</h1>
    <p>Share your project requirements with talented AI freelancers.</p>

    <div class="project-form-container">

        <?php if ($message != ""): ?>
            <p><?php echo htmlspecialchars($message); ?></p>
        <?php endif; ?>

        <form action="post_project.php" method="POST">

            <label>Project Title</label>
            <input type="text" name="project_title"
                   placeholder="Enter project title" required>

            <label>Project Description</label>
            <textarea name="description"
                      placeholder="Describe your project..."
                      required></textarea>

            <label>Required Skills</label>
            <input type="text" name="required_skills"
                   placeholder="e.g. Python, Machine Learning">

            <label>Budget (LKR)</label>
            <input type="number" name="budget"
                   placeholder="Enter your budget" min="1" step="0.01" required>

            <label>Deadline</label>
            <input type="date" name="deadline" min="<?php echo date('Y-m-d'); ?>" required>

            <button type="submit">Post Project</button>

        </form>

        <a href="client_dashboard.php">Back to Dashboard</a>

    </div>

</body>
</html>
