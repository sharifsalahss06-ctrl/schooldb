<?php
session_start();
if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
    header("Location: ../index.php");
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Admin Dashboard</h1>
        <nav>
            <a href="dashboard.php">Home</a>
            <a href="../logout.php">Logout</a>
        </nav>
    </header>

    <main>
        <h2>Welcome, Admin</h2>
        <p>Select a section to manage:</p>

        <div style="display: flex; gap: 20px; flex-wrap: wrap;">
            
            <div style="flex: 1; min-width: 200px; padding: 20px; border: 1px solid #ccc; background: #f9f9f9;">
                <h3> Pupils</h3>
                <p>Manage student records.</p>
                <a href="manage_pupils.php" class="btn">Manage Pupils</a>
            </div>

            <div style="flex: 1; min-width: 200px; padding: 20px; border: 1px solid #ccc; background: #f9f9f9;">
                <h3> Teachers</h3>
                <p>Manage staff records.</p>
                <a href="manage_teachers.php" class="btn">Manage Teachers</a>
            </div>

            <div style="flex: 1; min-width: 200px; padding: 20px; border: 1px solid #ccc; background: #f9f9f9;">
                <h3> Classes</h3>
                <p>View class capacities.</p>
                <a href="manage_classes.php" class="btn">View Classes</a>
            </div>

            <div style="flex: 1; min-width: 200px; padding: 20px; border: 1px solid #ccc; background: #eef;">
                <h3> Library</h3>
                <p>Track books and loans.</p>
                <a href="manage_library.php" class="btn">View Library</a>
            </div>

        </div>
    </main>
</body>
</html>