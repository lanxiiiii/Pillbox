<?php
// Connection lang. Ginagamit din ng log.php, api.php at cmd.php (device), kaya walang session dito.
// Local (XAMPP): walang kailangang i-set, gagana ang defaults.
// Online (Render): i-set ang DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT, DB_SSL sa Environment.
date_default_timezone_set('Asia/Manila');

$db = mysqli_init();
$flags = 0;
if (getenv('DB_SSL')) {   // kailangan ng cloud MySQL (Aiven, TiDB, atbp.)
  $flags = MYSQLI_CLIENT_SSL | MYSQLI_CLIENT_SSL_DONT_VERIFY_SERVER_CERT;
}
try {
  $db->real_connect(
    getenv('DB_HOST') ?: 'localhost',
    getenv('DB_USER') ?: 'root',
    getenv('DB_PASS') ?: '',
    getenv('DB_NAME') ?: 'pillbox',
    (int)(getenv('DB_PORT') ?: 3306),
    null,
    $flags
  );
} catch (mysqli_sql_exception $ex) {
  http_response_code(500);
  exit('Database connection failed.');
}
$db->set_charset("utf8mb4");
// Pareho dapat ng oras ng PHP at MySQL (ang cloud server ay madalas UTC), kung hindi, mali ang "Today" at "ago"
$db->query("SET time_zone = '+08:00'");

// Aling pasyente ang may-ari ng device key? Forbidden kapag wala.
function device_patient($key) {
  global $db;
  $key = (string)$key;
  $s = $db->prepare("SELECT id FROM users WHERE role='owner' AND device_key=?");
  $s->bind_param("s", $key);
  $s->execute();
  $r = $s->get_result()->fetch_assoc();
  if (!$r) { http_response_code(403); exit("Forbidden"); }
  return (int)$r['id'];
}
