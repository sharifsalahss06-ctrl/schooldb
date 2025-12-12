<?php
session_start();
// Security Check: Only parents allowed
if ($_SESSION['role'] !== 'parent') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$parent_id = $_SESSION['user_id'];

// Complex Query:
// We need to join Pupil table with Class table
// But we also need to join Parent_Pupil table to make sure we only get THIS parent's kids
$sql = "SELECT pupils.*, classes.class_name 
        FROM pupils 
        JOIN parent_pupil ON pupils.pupil_id = parent_pupil.pupil_id
        JOIN classes ON pupils.class_id = classes.class_id
        WHERE parent_pupil.parent_id = ?";

$stmt = $pdo->prepare($sql);
$stmt->execute([$parent_id]);
$children = $stmt->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Parent Portal</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Parent Dashboard</h1>
        <nav><a href="../logout.php">Logout</a></nav>
    </header>

    <main>
        <h2>Welcome, <?php echo htmlspecialchars($_SESSION['name']); ?></h2>
        
        <?php if (count($children) > 0): ?>
            <h3>Your Children</h3>
            <?php foreach ($children as $child): ?>
                <div style="border:1px solid #ddd; padding:15px; margin-bottom:15px;">
                    <h3><?php echo $child['first_name'] . " " . $child['last_name']; ?></h3>
                    <p><strong>Class:</strong> <?php echo $child['class_name']; ?></p>
                    <p><strong>Medical Records:</strong> <?php echo $child['medical_info']; ?></p>
                    <p><strong>Attendance:</strong> 98% (Excellent)</p>
                </div>
            <?php endforeach; ?>
        <?php else: ?>
            <p>No children are currently linked to your account.</p>
        <?php endif; ?>
    </main>
</body>
</html>