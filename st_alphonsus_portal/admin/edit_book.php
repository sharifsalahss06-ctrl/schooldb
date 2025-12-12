<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$id = $_GET['id'];

// Update the database for books
if (isset($_POST['update_book'])) {
    $status = $_POST['status'];
    $pupil_id = $_POST['pupil_id'];

    // If the book is 'Available' or 'Lost', remove the pupil link
    if ($status == 'Available' || $status == 'Lost') {
        $pupil_id = NULL;
    }

    $sql = "UPDATE library_books SET status=?, borrowed_by_pupil_id=? WHERE book_id=?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$status, $pupil_id, $id]);
    
    header("Location: manage_library.php");
    exit;
}

// look for the Book information
$stmt = $pdo->prepare("SELECT * FROM library_books WHERE book_id = ?");
$stmt->execute([$id]);
$book = $stmt->fetch();

// Get Pupils from a dropdown
$pupils = $pdo->query("SELECT * FROM pupils ORDER BY last_name ASC")->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Book</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header><h1>Update Book Status</h1></header>
    <main>
        <h3>Book: <?php echo $book['title']; ?></h3>
        
        <form method="POST">
            <label>Status:</label>
            <select name="status">
                <option value="Available" <?php if($book['status']=='Available') echo 'selected'; ?>>Available</option>
                <option value="On Loan" <?php if($book['status']=='On Loan') echo 'selected'; ?>>On Loan</option>
                <option value="Lost" <?php if($book['status']=='Lost') echo 'selected'; ?>>Lost</option>
            </select>

            <label>Borrowed By (Only if 'On Loan'):</label>
            <select name="pupil_id">
                <option value="">-- Select Pupil --</option>
                <?php foreach($pupils as $p): ?>
                    <option value="<?php echo $p['pupil_id']; ?>" 
                        <?php if($book['borrowed_by_pupil_id'] == $p['pupil_id']) echo 'selected'; ?>>
                        <?php echo $p['first_name'] . " " . $p['last_name']; ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <button type="submit" name="update_book" class="btn">Save Changes</button>
        </form>
    </main>
</body>
</html>