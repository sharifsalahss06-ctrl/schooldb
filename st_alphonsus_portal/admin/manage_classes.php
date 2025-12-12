<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

// Fetch classes AND the teacher responsible 
$sql = "SELECT classes.*, teachers.first_name, teachers.last_name 
        FROM classes 
        LEFT JOIN teachers ON classes.teacher_id = teachers.teacher_id
        ORDER BY class_name ASC";
$stmt = $pdo->query($sql);
$classes = $stmt->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Classes</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Manage Classes</h1>
        <nav><a href="dashboard.php">Back to Dashboard</a></nav>
    </header>

    <main>
        <h2>Class List</h2>
        
        <table>
            <thead>
                <tr>
                    <th>Class Name</th>
                    <th>Capacity</th>
                    <th>Teacher</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($classes as $c): ?>
                <tr>
                    <td><?php echo $c['class_name']; ?></td>
                    <td><?php echo $c['capacity']; ?></td>
                    <td>
                        <?php 
                        if ($c['first_name']) {
                            echo $c['first_name'] . " " . $c['last_name'];
                        } else {
                            echo "<span style='color:red;'>Unassigned</span>";
                        }
                        ?>
                    </td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </main>
</body>
</html>