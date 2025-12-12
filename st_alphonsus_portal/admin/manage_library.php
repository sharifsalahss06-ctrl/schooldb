<?php
session_start();
if ($_SESSION['role'] !== 'admin') { header("Location: ../index.php"); exit; }
require '../includes/db.php';

$sql = "SELECT library_books.*, pupils.first_name, pupils.last_name 
        FROM library_books 
        LEFT JOIN pupils ON library_books.borrowed_by_pupil_id = pupils.pupil_id
        ORDER BY title ASC";
$stmt = $pdo->query($sql);
$books = $stmt->fetchAll();
?>

<!DOCTYPE html>
<html>
<head>
    <title>School Library</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>School Library</h1>
        <nav><a href="dashboard.php">Back to Dashboard</a></nav>
    </header>

    <main>
        <h2>Book Inventory</h2>
        
        <table>
            <thead>
                <tr>
                    <th>Title</th>
                    <th>Status</th>
                    <th>Borrowed By</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($books as $b): ?>
                <tr>
                    <td><?php echo htmlspecialchars($b['title']); ?></td>
                    
                    <td style="font-weight:bold; color: 
                        <?php 
                        if($b['status'] == 'Available') echo 'green'; 
                        elseif($b['status'] == 'Lost') echo 'red'; 
                        else echo 'orange'; 
                        ?>">
                        <?php echo $b['status']; ?>
                    </td>

                    <td>
                        <?php 
                        if ($b['first_name']) {
                            echo htmlspecialchars($b['first_name'] . " " . $b['last_name']);
                        } else {
                            echo "-";
                        }
                        ?>
                    </td>
                    
                    <td>
                        <a href="edit_book.php?id=<?php echo $b['book_id']; ?>" class="btn">Edit</a>
                    </td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </main>
</body>
</html>