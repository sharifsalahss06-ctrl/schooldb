<?php
session_start();
if ($_SESSION['role'] !== 'teacher') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$teacher_id = $_SESSION['user_id'];

// Find the class ID that belongs to this teacher
$stmt = $pdo->prepare("SELECT * FROM classes WHERE teacher_id = ?");
$stmt->execute([$teacher_id]);
$class = $stmt->fetch();

// i need to Check if teacher actually has a class
if (!$class) {
    echo "<h1>Error</h1><p>You are not currently assigned to a class.</p>";
    exit;
}

// find the pupils only for this class
$stmt_pupils = $pdo->prepare("SELECT * FROM pupils WHERE class_id = ?");
$stmt_pupils->execute([$class['class_id']]);
$pupils = $stmt_pupils->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>My Class</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Class List: <?php echo $class['class_name']; ?></h1>
        <nav><a href="dashboard.php">Back</a></nav>
    </header>
    
    <main>
        <table>
            <tr>
                <th>Name</th>
                <th>Gender</th>
                <th>Medical Info</th>
            </tr>
            <?php foreach($pupils as $p): ?>
            <tr>
                <td><?php echo $p['first_name'] . " " . $p['last_name']; ?></td>
                <td><?php echo $p['gender']; ?></td>
                <td style="<?php echo $p['medical_info'] != 'None' ? 'color:red; font-weight:bold;' : ''; ?>">
                    <?php echo $p['medical_info']; ?>
                </td>
            </tr>
            <?php endforeach; ?>
        </table>
    </main>
</body>
</html>