<?php
// Start the session so we can remember who is logged in
session_start();

// Connect to the database
require 'includes/db.php';

$error_message = "";

// Check if the user has clicked the "Log In" button (form submitted)
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    
    // Get the username and password they typed in
    $user = trim($_POST['username']);
    $pass = trim($_POST['password']);

    // ---------------------------------------------------
    // CHECK 1: Is this an ADMIN?
    // ---------------------------------------------------
    $stmt = $pdo->prepare("SELECT * FROM admin_users WHERE username = ?");
    $stmt->execute([$user]);
    $admin = $stmt->fetch();

    // Verify password for Admin
    if ($admin && password_verify($pass, $admin['password_hash'])) {
        $_SESSION['user_id'] = $admin['user_id'];
        $_SESSION['role'] = 'admin';
        $_SESSION['name'] = $admin['username'];
        
        // Send them to the Admin Dashboard
        header("Location: admin/dashboard.php");
        exit;
    }

    // ---------------------------------------------------
    // CHECK 2: Is this a TEACHER?
    // ---------------------------------------------------
    $stmt = $pdo->prepare("SELECT * FROM teachers WHERE username = ?");
    $stmt->execute([$user]);
    $teacher = $stmt->fetch();

    // Verify password for Teacher
    if ($teacher && password_verify($pass, $teacher['password'])) {
        $_SESSION['user_id'] = $teacher['teacher_id'];
        $_SESSION['role'] = 'teacher';
        $_SESSION['name'] = $teacher['first_name'] . " " . $teacher['last_name'];
        
        // Send them to the Teacher Dashboard
        header("Location: teacher/dashboard.php");
        exit;
    }

    // ---------------------------------------------------
    // CHECK 3: Is this a PARENT?
    // ---------------------------------------------------
    $stmt = $pdo->prepare("SELECT * FROM parents WHERE username = ?");
    $stmt->execute([$user]);
    $parent = $stmt->fetch();

    // Verify password for Parent
    if ($parent && password_verify($pass, $parent['password'])) {
        $_SESSION['user_id'] = $parent['parent_id'];
        $_SESSION['role'] = 'parent';
        $_SESSION['name'] = $parent['full_name'];
        
        // Send them to the Parent Dashboard
        header("Location: parent/dashboard.php");
        exit;
    }

    // If we get here, no match was found in any table
    $error_message = "Invalid Username or Password. Please try again.";
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>St Alphonsus Login</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body style="display:flex; justify-content:center; align-items:center; height:100vh;">

    <div class="login-wrapper">
        <h2 style="color:#003366;">St Alphonsus Portal</h2>
        <p>Please log in to continue.</p>
        
        <?php if($error_message): ?>
            <p style="color: red; background: #ffe6e6; padding: 5px; border-radius: 3px;">
                <?php echo $error_message; ?>
            </p>
        <?php endif; ?>

        <form method="POST" action="index.php">
            <label style="text-align:left; display:block;">Username:</label>
            <input type="text" name="username" placeholder="e.g. admin" required>
            
            <label style="text-align:left; display:block;">Password:</label>
            <input type="password" name="password" required>
            
            <button type="submit" class="btn" style="width:100%;">Log In</button>
        </form>
        
        <br>
        <p><small>Testing Credentials:<br>
        Admin: <strong>admin</strong> / <strong>password123</strong><br>
        Teacher: <strong>sjones</strong> / <strong>password123</strong><br>
        Parent: <strong>jdoe</strong> / <strong>password123</strong></small></p>
    </div>

</body>
</html>