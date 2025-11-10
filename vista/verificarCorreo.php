<?php
include_once "../backend/conexion.php";

$message = "";
$messageType = ""; // success or error

try {
    // Recoger el token desde la URL
    $token = $_GET['token'];

    // Conectar a la base de datos
    $objetoConexion = new Conexion();
    $con = $objetoConexion->conectar();

    // Verificar si el token es válido y no ha expirado
    $sql = "SELECT * FROM usuarios WHERE verification_token = ? AND verification_token_expiration > NOW()";
    $stmt = $con->prepare($sql);
    $stmt->execute([$token]);

    if ($stmt->rowCount() > 0) {
        // Actualizar el estado del usuario para marcarlo como verificado
        $sqlUpdate = "UPDATE usuarios SET verification_token = NULL, verification_token_expiration = NULL WHERE verification_token = ?";
        $stmtUpdate = $con->prepare($sqlUpdate);
        $stmtUpdate->execute([$token]);

        $message = "¡Cuenta verificada con éxito! Ahora puedes iniciar sesión.";
        $messageType = "success";
    } else {
        $message = "El enlace de verificación no es válido o ha expirado.";
        $messageType = "error";
    }
} catch (PDOException $e) {
    $message = "Error al verificar la cuenta: " . $e->getMessage();
    $messageType = "error";
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Verificación de Cuenta</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background: #fff;
            padding: 20px 30px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-align: center;
            max-width: 400px;
            width: 100%;
        }
        .container h1 {
            font-size: 24px;
            margin-bottom: 20px;
        }
        .message {
            padding: 15px;
            border-radius: 5px;
            font-size: 16px;
            margin-bottom: 20px;
        }
        .message.success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .message.error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .btn {
            text-decoration: none;
            background-color: #007bff;
            color: #fff;
            padding: 10px 20px;
            border-radius: 5px;
            font-size: 16px;
            display: inline-block;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Verificación de Cuenta</h1>
        <div class="message <?= $messageType; ?>">
            <?= $message; ?>
        </div>
        <?php if ($messageType === "success"): ?>
            <a href="login.html" class="btn">Iniciar Sesión</a>
        <?php endif; ?>
    </div>
</body>
</html>
