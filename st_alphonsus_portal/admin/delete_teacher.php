<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$id = $_GET['id'];

try {
    $stmt = $pdo->prepare("DELETE FROM teachers WHERE teacher_id = ?");
    $stmt->execute([$id]);
    header("Location: manage_teachers.php");
} catch (PDOException $e) {
    
    echo "<h1>Error</h1>";
    echo "<p>Cannot delete this teacher because they are currently assigned to a Class.</p>";
    echo "<p><a href='manage_teachers.php'>Go Back</a></p>";
}
?>