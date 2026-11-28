
<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | AI Freelance</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            color: #172554;
        }

        .navbar {
            background: #111c3b;
            color: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar h2 {
            margin: 0;
        }

        .logout {
            color: white;
            background: #3978f6;
            padding: 10px 18px;
            border-radius: 8px;
            text-decoration: none;
        }

        .container {
            max-width: 900px;
            margin: 70px auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        h1 {
            color: #172554;
        }

        p {
            color: #64748b;
            line-height: 1.7;
        }
    </style>
</head>

<body>

    <div class="navbar">
        <h2>AI Freelance.</h2>
        <a href="logout.php" class="logout">Logout</a>
    </div>

    <div class="container">
        <h1>Welcome, <?php echo htmlspecialchars($_SESSION['full_name']); ?>!</h1>

        <p>You have successfully logged in to AI Freelance.</p>

        <p>
            Account Type:
            <strong>
                <?php echo htmlspecialchars($_SESSION['account_type']); ?>
            </strong>
        </p>
    </div>

</body>
</html>
