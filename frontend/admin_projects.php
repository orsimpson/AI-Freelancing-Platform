
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'admin') {
    header("Location: login.php");
    exit();
}

$sql = "SELECT 
            p.project_id,
            p.project_title,
            p.budget,
            p.deadline,
            p.status,
            p.created_at,
            u.full_name AS client_name
        FROM projects p
        JOIN users u ON p.client_id = u.user_id
        ORDER BY p.project_id DESC";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Monitor Projects | Admin</title>
    <link rel="stylesheet" href="style.css">

    <style>
        body {
            background: #f5f3ff;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 40px;
            color: #312e81;
        }

        .container {
            max-width: 1200px;
            margin: 30px auto;
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 8px 30px rgba(49, 46, 129, 0.10);
        }

        .top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 15px;
        }

        h1 {
            color: #4c1d95;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #777;
            margin: 0;
        }

        .back-btn {
            background: #6d28d9;
            color: white;
            padding: 11px 18px;
            text-decoration: none;
            border-radius: 9px;
        }

        .back-btn:hover {
            background: #4c1d95;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            min-width: 850px;
        }

        th {
            background: #ede9fe;
            color: #4c1d95;
            text-align: left;
            padding: 16px;
        }

        td {
            padding: 16px;
            border-bottom: 1px solid #eee;
            color: #444;
        }

        tr:hover td {
            background: #faf8ff;
        }

        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            background: #ede9fe;
            color: #6d28d9;
            font-size: 12px;
            font-weight: bold;
            text-transform: capitalize;
        }

        .count {
            color: #777;
            margin-top: 20px;
            font-size: 14px;
        }

        .empty {
            text-align: center;
            padding: 25px;
            color: #777;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="top">
        <div>
            <h1>Monitor Projects</h1>
            <p class="subtitle">
                View and monitor all projects on the AI Freelancing Platform.
            </p>
        </div>

        <a href="admin_dashboard.php" class="back-btn">
            ← Back to Dashboard
        </a>
    </div>

    <div class="table-wrapper">
        <table>
            <tr>
                <th>Project ID</th>
                <th>Project Title</th>
                <th>Client</th>
                <th>Budget</th>
                <th>Deadline</th>
                <th>Status</th>
            </tr>

            <?php if ($result->num_rows > 0) { ?>

                <?php while ($project = $result->fetch_assoc()) { ?>
                <tr>
                    <td><?php echo htmlspecialchars($project['project_id']); ?></td>

                    <td><?php echo htmlspecialchars($project['project_title']); ?></td>

                    <td><?php echo htmlspecialchars($project['client_name']); ?></td>

                    <td>
                        <?php echo number_format((float)$project['budget'], 2); ?>
                    </td>

                    <td><?php echo htmlspecialchars($project['deadline']); ?></td>

                    <td>
                        <span class="status">
                            <?php echo htmlspecialchars($project['status']); ?>
                        </span>
                    </td>
                </tr>
                <?php } ?>

            <?php } else { ?>

                <tr>
                    <td colspan="6" class="empty">
                        No projects available.
                    </td>
                </tr>

            <?php } ?>
        </table>
    </div>

    <p class="count">
        Total Projects: <?php echo $result->num_rows; ?>
    </p>

</div>

</body>
</html>
