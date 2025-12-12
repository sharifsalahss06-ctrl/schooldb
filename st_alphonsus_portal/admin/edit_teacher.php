<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$id = $_GET['id'];

if (isset($_POST['update_teacher'])) {
    $sql = "UPDATE teachers SET first_name=?, last_name=?, email=?, phone=?, annual_salary=?, username=? WHERE teacher_id=?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$_POST['fname'], $_POST['lname'], $_POST['email'], $_POST['phone'], $_POST['salary'], $_POST['user'], $id]);
    header("Location: manage_teachers.php");
    exit;
}

$stmt = $pdo->prepare("SELECT * FROM teachers WHERE teacher_id = ?");
$stmt->execute([$id]);
$teacher = $stmt->fetch();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Teacher</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header><h1>Edit Teacher</h1></header>
    <main>
        <form method="POST">
            <label>First Name:</label> <input type="text" name="fname" value="<?php echo $teacher['first_name']; ?>" required>
            <label>Last Name:</label> <input type="text" name="lname" value="<?php echo $teacher['last_name']; ?>" required>
            <label>Email:</label> <input type="text" name="email" value="<?php echo $teacher['email']; ?>" required>
            <label>Phone:</label> <input type="text" name="phone" value="<?php echo $teacher['phone']; ?>" required>
            <label>Salary:</label> <input type="text" name="salary" value="<?php echo $teacher['annual_salary']; ?>" required>
            <label>Username:</label> <input type="text" name="user" value="<?php echo $teacher['username']; ?>" required>

            <button type="submit" name="update_teacher" class="btn">Update Details</button>
        </form>
    </main>
</body>
</html>