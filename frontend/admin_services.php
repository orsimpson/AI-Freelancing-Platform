
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'admin') {
    header("Location: login.php");
    exit();
}

$result = $conn->query("SELECT * FROM ai_services ORDER BY service_id DESC");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage AI Services | Admin</title>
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
            max-width: 1000px;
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
            <h1>Manage AI Services</h1>
            <p class="subtitle">View AI services available on the platform.</p>
        </div>

        <a href="admin_dashboard.php" class="back-btn">
            ← Back to Dashboard
        </a>
    </div>

    <div class="table-wrapper">
        <table>
            <tr>
                <th>Service ID</th>
                <th>Service Name</th>
            </tr>

            <?php while ($service = $result->fetch_assoc()) { ?>
            <tr>
                <td><?php echo htmlspecialchars($service['service_id']); ?></td>
                <td><?php echo htmlspecialchars($service['service_name']); ?></td>
            </tr>
            <?php } ?>
        </table>
    </div>

    <p class="count">
        Total AI Services: <?php echo $result->num_rows; ?>
    </p>

</div>

</body>
</html>
