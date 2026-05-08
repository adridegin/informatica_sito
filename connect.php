<?php

$host = "localhost";
$dbname = "db";
$username = "root";
$password = "";

try{
    $conn = new PDO("mysql:host=$host;dbname=$dbname",$username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connessione al database riuscita";
}catch (PDOException $e){
    echo "Errore di connessione: ", $e->getMessage();
}

?>