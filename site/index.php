<?php
$servername = "10.10.20.11";
$user = "m340user";
$pass = "m340pass";
$dbname = "m340db";

$conn = new mysqli($servername, $user, $pass, $dbname);
if ($conn->connect_error) {
    die("Connessione fallita: " . $conn->connect_error);
}

echo "<h2>Connessione riuscita a $dbname</h2>";

$result = $conn->query("SHOW TABLES");
while($row = $result->fetch_array()) {
    echo $row[0] . "<br>";
}
$conn->close();
?>
