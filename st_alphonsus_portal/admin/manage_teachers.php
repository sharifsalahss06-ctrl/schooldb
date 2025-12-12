<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

// Fetch all teachers
$stmt = $pdo->query("SELECT * FROM teachers ORDER BY last_name ASC");
$teachers = $stmt->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Teachers</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Manage Teachers</h1>
        <nav>
            <a href="dashboard.php">Dashboard</a>
            <a href="../logout.php">Logout</a>
        </nav>
    </header>

    <main>
        <h2>Staff List</h2>
        <a href="add_teacher.php" class="btn">Add New Teacher</a>
        
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Salary</th>
                    <th>Username</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($teachers as $t): ?>
                <tr>
                    <td><?php echo htmlspecialchars($t['first_name'] . " " . $t['last_name']); ?></td>
                    <td><?php echo htmlspecialchars($t['email']); ?></td>
                    <td>£<?php echo number_format($t['annual_salary']); ?></td>
                    <td><?php echo htmlspecialchars($t['username']); ?></td>
                    <td>
                        <a href="edit_teacher.php?id=<?php echo $t['teacher_id']; ?>" style="color: blue;">Edit</a> | 
                        <a href="delete_teacher.php?id=<?php echo $t['teacher_id']; ?>" 
                           onclick="return confirm('Are you sure?');" 
                           style="color: red;">Delete</a>
                    </td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </main>
</body>
</html>