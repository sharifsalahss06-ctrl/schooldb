<?php
session_start();
// Security Check: Only teachers allowed
if ($_SESSION['role'] !== 'teacher') { header("Location: ../index.php"); exit; }
?>

<!DOCTYPE html>
<html>
<head>
    <title>Staff Room</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Staff Portal</h1>
        <nav>
            <a href="dashboard.php">Home</a>
            <a href="../logout.php">Logout</a>
        </nav>
    </header>

    <main>
        <h2>Hello, <?php echo htmlspecialchars($_SESSION['name']); ?></h2>
        <p>Welcome to the digital staff room.</p>
        
        <div style="display: flex; gap: 20px;">
            <div style="flex: 1; padding: 20px; background: #eef; border-radius: 5px; border: 1px solid #ccc;">
                <h3>Your Class</h3>
                <p>View your student list and medical info.</p>
                <a href="my_class.php" class="btn">View My Class List</a>
            </div>

            <div style="flex: 1; padding: 20px; background: #eef; border-radius: 5px; border: 1px solid #ccc;">
                <h3>School Library</h3>
                <p>Check book availability and active loans.</p>
                <a href="library.php" class="btn">View Library</a>
            </div>
        </div>
    </main>
</body>
</html>