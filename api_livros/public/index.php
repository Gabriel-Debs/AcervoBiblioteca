<?php

//config. de erros
error_reporting(E_ALL);
ini_set('display_errors', 1);

//cabeçalho para o json
header('Content-Type: application/json; charset=utf-8');
$origin = $_SERVER['HTTP_ORIGIN'] ?? '*';
header('Access-Control-Allow-Origin: ' . $origin);
header('Access-Control-Allow-Methods: GET, POST, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');

if($_SERVER['REQUEST_METHOD'] === 'OPTIONS'){
    http_response_code (204);
    exit;
}

//importação de códigos
require_once '../config/db.php';
require_once '../app/controller/UsuarioController.php';

try{
    $database = new Database();
    $db = $database->getConnection();

    //recuperar url, conifg. rotas
    $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
    $route = basename($path);
    $method = $_SERVER['REQUEST_METHOD'];

    switch($route){
        case 'health':
            echo json_encode(['status' => 'ok - Sistema On-line!']);
            http_response_code(200);
            break; // Faltava o break

        case 'login':
            if($method === 'POST'){
                $usuariocontroller = new UsuarioController($db);
                $usuariocontroller->loginUsuario(); 
            } else {
                http_response_code(405);
                echo json_encode(['error' => 'Método não permitido']);
            }
            break;
            
        default:
            http_response_code(404);
            echo json_encode(['error' => 'Rota não encontrada']);
            break;
    }
}catch (Throwable $e){
    http_response_code(500);
    echo json_encode([
        'error' => 'Erro interno do servidor',
        'detalhe' => $e->getMessage()
    ]);
}
?>