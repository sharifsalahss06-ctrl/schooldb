<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

// SQL to fetch all pupils and their class name
// I used a LEFT JOIN so we see the class name (e.g. 'Year 1') instead of just the ID number
$sql = "SELECT pupils.*, classes.class_name 
        FROM pupils 
        LEFT JOIN classes ON pupils.class_id = classes.class_id 
        ORDER BY last_name ASC";
$stmt = $pdo->query($sql);
$pupils = $stmt->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Pupils</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Manage Pupils</h1>
        <nav>
            <a href="dashboard.php">Dashboard</a>
            <a href="../logout.php">Logout</a>
        </nav>
    </header>

    <main>
        <h2>Current Pupil List</h2>
        <a href="add_pupil.php" class="btn">Add New Pupil</a>
        
        <table>
            <thead>
                <tr>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Class</th>
                    <th>Medical Info</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($pupils as $pupil): ?>
                <tr>
                    <td><?php echo htmlspecialchars($pupil['first_name']); ?></td>
                    <td><?php echo htmlspecialchars($pupil['last_name']); ?></td>
                    <td><?php echo htmlspecialchars($pupil['class_name']); ?></td>
                    <td><?php echo htmlspecialchars($pupil['medical_info']); ?></td>
                    <td>
                        <a href="edit_pupil.php?id=<?php echo $pupil['pupil_id']; ?>" style="color: blue;">Edit</a> 
                        | 
                        <a href="delete_pupil.php?id=<?php echo $pupil['pupil_id']; ?>" 
                           onclick="return confirm('Are you sure you want to delete this pupil?');" 
                           style="color: red;">Delete</a>
                    </td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </main>
</body>
</html>