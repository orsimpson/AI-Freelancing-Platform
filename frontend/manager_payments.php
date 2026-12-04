
<?php
session_start();
require_once 'config/db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['account_type'] != 'manager') {
    header("Location: login.php");
    exit();
}

$result = $conn->query(
    "SELECT 
        p.payment_id,
        p.project_id,
        p.amount,
        p.payment_method,
        p.payment_status,
        p.payment_date,
        u.full_name AS client_name
     FROM payments p
     JOIN projects pr ON p.project_id = pr.project_id
     JOIN users u ON pr.client_id = u.user_id
     ORDER BY p.payment_id DESC"
);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Payment Reports | Manager</title>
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
            padding: 15px;
            white-space: nowrap;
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
            <h1>Payment Reports</h1>
            <p class="subtitle">Monitor platform payment activities and transactions.</p>
        </div>

        <a href="manager_dashboard.php" class="back-btn">
            ← Back to Dashboard
        </a>
    </div>

    <div class="table-wrapper">
        <table>
            <tr>
                <th>Payment ID</th>
                <th>Project ID</th>
                <th>Client Name</th>
                <th>Amount</th>
                <th>Payment Method</th>
                <th>Payment Status</th>
                <th>Payment Date</th>
            </tr>

            <?php while ($payment = $result->fetch_assoc()) { ?>
            <tr>
                <td><?php echo htmlspecialchars($payment['payment_id']); ?></td>
                <td><?php echo htmlspecialchars($payment['project_id']); ?></td>
                <td><?php echo htmlspecialchars($payment['client_name']); ?></td>
                <td>Rs. <?php echo number_format($payment['amount'], 2); ?></td>
                <td><?php echo htmlspecialchars($payment['payment_method'] ?? 'N/A'); ?></td>
                <td>
                    <span class="status">
                        <?php echo htmlspecialchars($payment['payment_status']); ?>
                    </span>
                </td>
                <td><?php echo htmlspecialchars($payment['payment_date']); ?></td>
            </tr>
            <?php } ?>
        </table>
    </div>

    <p class="count">
        Total payment records: <?php echo $result->num_rows; ?>
    </p>

</div>

</body>
</html>
