<?php
declare(strict_types=1);
if (session_status() !== PHP_SESSION_ACTIVE) session_start();

define('STORE_NAME', 'Pata & Cia');
$base = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? '/')), '/');
if (str_ends_with($base, '/admin')) $base = substr($base, 0, -6);
define('BASE_URL', $base === '' ? '' : $base);

$host='localhost'; $dbname='petshop'; $dbuser='root'; $dbpass='';
try {
  $pdo=new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4",$dbuser,$dbpass,[
    PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES=>false
  ]);
} catch(PDOException $e) {
  http_response_code(500); exit('Erro ao conectar ao banco. Confira config.php e importe database/petshop.sql.');
}
