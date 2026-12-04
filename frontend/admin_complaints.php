
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'admin') {
    header("Location: login.php");
    exit();
}

$sql = "SELECT
            c.complaint_id,
            c.assignment_id,
            c.subject,
            c.description,
            c.status,
            c.created_at,
            c.resolved_at,
            reporter.full_name AS reporter_name,
            accused.full_name AS accused_name
        FROM complaints c
        LEFT JOIN users reporter
            ON c.reported_by = reporter.user_id
        LEFT JOIN users accused
            ON c.reported_against = accused.user_id
        ORDER BY c.created_at DESC";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Complaints | Admin</title>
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
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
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
            min-width: 1100px;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background: #ede9fe;
            color: #4c1d95;
            text-align: left;
            padding: 15px;
        }

        td {
            padding: 15px;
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
            <h1>Manage Complaints</h1>
            <p class="subtitle">
                Review and monitor complaints submitted by platform users.
            </p>
        </div>

        <a href="admin_dashboard.php" class="back-btn">
            ← Back to Dashboard
        </a>
    </div>

    <div class="table-wrapper">
        <table>
            <tr>
                <th>Complaint ID</th>
                <th>Assignment ID</th>
                <th>Subject</th>
                <th>Reported By</th>
                <th>Reported Against</th>
                <th>Description</th>
                <th>Status</th>
                <th>Date</th>
            </tr>

            <?php if ($result->num_rows > 0) { ?>

                <?php while ($complaint = $result->fetch_assoc()) { ?>
                <tr>
                    <td><?php echo htmlspecialchars($complaint['complaint_id']); ?></td>
                    <td><?php echo htmlspecialchars($complaint['assignment_id']); ?></td>
                    <td><?php echo htmlspecialchars($complaint['subject']); ?></td>

                    <td>
                        <?php echo htmlspecialchars($complaint['reporter_name'] ?? 'Unknown'); ?>
                    </td>

                    <td>
                        <?php echo htmlspecialchars($complaint['accused_name'] ?? 'Unknown'); ?>
                    </td>

                    <td><?php echo htmlspecialchars($complaint['description']); ?></td>

                    <td>
                        <span class="status">
                            <?php echo htmlspecialchars($complaint['status']); ?>
                        </span>
                    </td>

                    <td><?php echo htmlspecialchars($complaint['created_at']); ?></td>
                </tr>
                <?php } ?>

            <?php } else { ?>

                <tr>
                    <td colspan="8" class="empty">
                        No complaints have been submitted yet.
                    </td>
                </tr>

            <?php } ?>
        </table>
    </div>

    <p class="count">
        Total Complaints: <?php echo $result->num_rows; ?>
    </p>

</div>

</body>
</html>
