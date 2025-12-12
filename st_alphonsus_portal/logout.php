<?php
session_start();

// Unset all variables
$_SESSION = array();

// Destroy the session
session_destroy();

// Redirect back to the login page
header("Location: index.php");
exit;
?>