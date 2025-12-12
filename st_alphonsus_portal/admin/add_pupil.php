<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$msg = "";

// Check if form is submitted
if (isset($_POST['submit_btn'])) {
    // Get data from form
    $fname = $_POST['first_name'];
    $lname = $_POST['last_name'];
    $dob = $_POST['dob'];
    $gender = $_POST['gender'];
    $address = $_POST['address'];
    $med = $_POST['medical_info'];
    $class_id = $_POST['class_id'];

    // validation
    if (empty($fname) || empty($lname)) {
        $msg = "Please fill in all required fields.";
    } else {
        // Insert Query
        $sql = "INSERT INTO pupils (first_name, last_name, dob, gender, address, medical_info, class_id) 
                VALUES (?, ?, ?, ?, ?, ?, ?)";
        $stmt = $pdo->prepare($sql);
        
        if ($stmt->execute([$fname, $lname, $dob, $gender, $address, $med, $class_id])) {
            // Redirect to list page
            header("Location: manage_pupils.php");
            exit;
        } else {
            $msg = "Error adding pupil.";
        }
    }
}

// Get classes for dropdown
$classes = $pdo->query("SELECT * FROM classes")->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Add Pupil</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Admin Portal</h1>
        <nav><a href="manage_pupils.php">Back to List</a></nav>
    </header>

    <main>
        <h2>Enroll New Pupil</h2>
        <?php if($msg) echo "<p style='color:red;'>$msg</p>"; ?>

        <form method="POST">
            <label>First Name:</label>
            <input type="text" name="first_name" required>

            <label>Last Name:</label>
            <input type="text" name="last_name" required>

            <label>Date of Birth:</label>
            <input type="date" name="dob" required>

            <label>Gender:</label>
            <select name="gender">
                <option value="M">Male</option>
                <option value="F">Female</option>
                <option value="Other">Other</option>
            </select>

            <label>Address:</label>
            <textarea name="address" required></textarea>

            <label>Medical Info (Optional):</label>
            <input type="text" name="medical_info">

            <label>Assign Class:</label>
            <select name="class_id">
                <?php foreach($classes as $c): ?>
                    <option value="<?php echo $c['class_id']; ?>"><?php echo $c['class_name']; ?></option>
                <?php endforeach; ?>
            </select>

            <button type="submit" name="submit_btn" class="btn">Save Pupil</button>
        </form>
    </main>
</body>
</html>