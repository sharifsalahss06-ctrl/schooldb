<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$id = $_GET['id']; // Get the pupil ID

// allows you to update student information for example first and last name
if (isset($_POST['update_btn'])) {
    $sql = "UPDATE pupils SET first_name=?, last_name=?, address=?, medical_info=?, class_id=? WHERE pupil_id=?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([
        $_POST['first_name'], 
        $_POST['last_name'], 
        $_POST['address'], 
        $_POST['medical_info'], 
        $_POST['class_id'], 
        $id
    ]);
    header("Location: manage_pupils.php"); // Go back to list
    exit;
}

// get  the current pupil data to fill the form boxes
$stmt = $pdo->prepare("SELECT * FROM pupils WHERE pupil_id = ?");
$stmt->execute([$id]);
$pupil = $stmt->fetch();

// Get classes for dropdown
$classes = $pdo->query("SELECT * FROM classes")->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Pupil</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header><h1>Edit Record</h1></header>
    <main>
        <form method="POST">
            <label>First Name:</label>
            <input type="text" name="first_name" value="<?php echo $pupil['first_name']; ?>" required>

            <label>Last Name:</label>
            <input type="text" name="last_name" value="<?php echo $pupil['last_name']; ?>" required>

            <label>Address:</label>
            <textarea name="address"><?php echo $pupil['address']; ?></textarea>

            <label>Medical Info:</label>
            <input type="text" name="medical_info" value="<?php echo $pupil['medical_info']; ?>">

            <label>Class:</label>
            <select name="class_id">
                <?php foreach($classes as $c): ?>
                    <option value="<?php echo $c['class_id']; ?>" 
                        <?php if($c['class_id'] == $pupil['class_id']) echo 'selected'; ?>>
                        <?php echo $c['class_name']; ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <button type="submit" name="update_btn" class="btn">Update Record</button>
        </form>
    </main>
</body>
</html>