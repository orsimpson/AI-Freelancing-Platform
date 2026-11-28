
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register | AI Freelance</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(120deg, #111c3b, #304fc5);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 20px;
        }

        .register-container {
            width: 100%;
            max-width: 460px;
            background: white;
            padding: 38px;
            border-radius: 18px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
        }

        .logo {
            text-align: center;
            font-size: 25px;
            font-weight: bold;
            color: #172554;
            margin-bottom: 25px;
        }

        .logo span {
            color: #3978f6;
        }

        h2 {
            text-align: center;
            color: #172554;
            font-size: 27px;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #718096;
            font-size: 14px;
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #243253;
            font-size: 14px;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #dce3f0;
            border-radius: 9px;
            font-size: 14px;
            outline: none;
            background: white;
        }

        input:focus, select:focus {
            border-color: #3978f6;
            box-shadow: 0 0 0 3px rgba(57,120,246,0.1);
        }

        .register-btn {
            width: 100%;
            padding: 14px;
            background: #3978f6;
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 8px;
        }

        .register-btn:hover {
            background: #2459c7;
        }

        .login-text {
            text-align: center;
            margin-top: 24px;
            color: #64748b;
            font-size: 14px;
        }

        a {
            color: #3978f6;
            text-decoration: none;
        }

        .back-home {
            display: block;
            text-align: center;
            margin-top: 18px;
            font-size: 13px;
        }

        @media (max-width: 480px) {
            .register-container {
                padding: 28px 22px;
            }
        }
    </style>
</head>

<body>

    <div class="register-container">

        <div class="logo">AI Freelance<span>.</span></div>

        <h2>Create Account</h2>
        <p class="subtitle">Join our AI freelancing community today!</p>

        <form action="register_process.php" method="POST" id="registerForm">

            <div class="form-group">
                <label for="full_name">Full Name</label>
                <input
                    type="text"
                    id="full_name"
                    name="full_name"
                    placeholder="Enter your full name"
                    required
                >
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input
                    type="email"
                    id="email"
                    name="email"
                    placeholder="Enter your email"
                    required
                >
            </div>

            <div class="form-group">
                <label for="role">Account Type</label>
                <select id="role" name="account_type" required>
                    <option value="">Select your account type</option>
                    <option value="freelancer">Freelancer</option>
                    <option value="client">Client / Organization</option>
                </select>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Create a password"
                    minlength="6"
                    required
                >
            </div>

            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input
                    type="password"
                    id="confirmPassword"
                    name="confirm_password"
                    placeholder="Confirm your password"
                    required
                >
            </div>

            <button type="submit" class="register-btn">
                Create Account
            </button>

        </form>

        <p class="login-text">
            Already have an account?
            <a href="login.php">Login</a>
        </p>

        <a href="index.php" class="back-home">
            ← Back to Home
        </a>

    </div>

    <script>
        document.getElementById("registerForm").addEventListener("submit", function(event) {

            const password = document.getElementById("password").value;
            const confirmPassword = document.getElementById("confirmPassword").value;

            if (password !== confirmPassword) {
                event.preventDefault();
                alert("Passwords do not match!");
            }

        });
    </script>

</body>
</html>
