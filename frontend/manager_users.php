
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'manager') {
    header("Location: login.php");
    exit();
}

$result = $conn->query(
    "SELECT user_id, full_name, email, account_type
     FROM users ORDER BY user_id DESC"
);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Reports | Manager</title>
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
            max-width: 1100px;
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
            margin: 0 0 8px;
            color: #4c1d95;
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

        .role {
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
    </style>
</head>

<body>

<div class="container">

    <div class="top">
        <div>
            <h1>User Reports</h1>
            <p class="subtitle">View and monitor registered platform users.</p>
        </div>

        <a href="manager_dashboard.php" class="back-btn">
            ← Back to Dashboard
        </a>
    </div>

    <div class="table-wrapper">
        <table>
            <tr>
                <th>User ID</th>
                <th>Full Name</th>
                <th>Email Address</th>
                <th>Account Type</th>
            </tr>

            <?php while ($user = $result->fetch_assoc()) { ?>
            <tr>
                <td><?php echo htmlspecialchars($user['user_id']); ?></td>
                <td><?php echo htmlspecialchars($user['full_name']); ?></td>
                <td><?php echo htmlspecialchars($user['email']); ?></td>
                <td>
                    <span class="role">
                        <?php echo htmlspecialchars($user['account_type']); ?>
                    </span>
                </td>
            </tr>
            <?php } ?>
        </table>
    </div>

    <p class="count">
        Total registered users:
        <?php echo $result->num_rows; ?>
    </p>

</div>

</body>
</html>
