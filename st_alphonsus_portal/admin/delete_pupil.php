<?php
session_start();
// check what user it is as each user has diffrent powers depending if they are a teacher,admin or parent
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

// Check if ID is present
if (isset($_GET['id'])) {
    $id = $_GET['id'];
    
    // Run delete query
    $stmt = $pdo->prepare("DELETE FROM pupils WHERE pupil_id = ?");
    $stmt->execute([$id]);
}

// go back to the  main list
header("Location: manage_pupils.php");
exit;
?>