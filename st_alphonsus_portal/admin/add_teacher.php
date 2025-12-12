<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$msg = "";

if (isset($_POST['save_teacher'])) {
    $fname = $_POST['first_name'];
    $lname = $_POST['last_name'];
    $email = $_POST['email'];
    $phone = $_POST['phone'];
    $salary = $_POST['annual_salary'];
    $user = $_POST['username'];
    $pass = $_POST['password'];

    // i have to Hash the password before saving
    $hashed_password = password_hash($pass, PASSWORD_DEFAULT);

    $sql = "INSERT INTO teachers (first_name, last_name, email, phone, annual_salary, username, password) 
            VALUES (?, ?, ?, ?, ?, ?, ?)";
    $stmt = $pdo->prepare($sql);

    try {
        $stmt->execute([$fname, $lname, $email, $phone, $salary, $user, $hashed_password]);
        header("Location: manage_teachers.php");
        exit;
    } catch (PDOException $e) {
        $msg = "Error: " . $e->getMessage();
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Add Teacher</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header><h1>Add New Teacher</h1></header>
    <main>
        <?php if($msg) echo "<p style='color:red'>$msg</p>"; ?>
        <form method="POST">
            <label>First Name:</label> <input type="text" name="first_name" required>
            <label>Last Name:</label> <input type="text" name="last_name" required>
            <label>Email:</label> <input type="text" name="email" required>
            <label>Phone:</label> <input type="text" name="phone" required>
            <label>Annual Salary (£):</label> <input type="text" name="annual_salary" required>
            
            <h3>Login Details</h3>
            <label>Username:</label> <input type="text" name="username" required>
            <label>Password:</label> <input type="password" name="password" required>

            <button type="submit" name="save_teacher" class="btn">Save Teacher</button>
        </form>
    </main>
</body>
</html>