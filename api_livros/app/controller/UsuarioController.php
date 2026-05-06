<?php

require_once __DIR__ . '/../model/UsuarioModel.php';
require_once __DIR__ . '/../view/UsuarioView.php';


class UsuarioController{
    private $modelUsuario;
    private $viewUsuario;

    public function __construct($db){
        $this->modelUsuario = new UsuarioModel($db);
        $this->viewUsuario = new UsuarioView();
    }

    public function loginUsuario(){
        $data = json_decode(file_get_contents("php://input"), true);
    
        if(isset($data['email']) && isset($data['senha'])){
            $usuario = $this->modelUsuario->loginUser($data['email'], $data['senha']);
        
            if($usuario){
                // Se encontrar o usuário, envia os dados dele
                $this->viewUsuario->sendResponse($usuario, 200);
            } else {
                // Se não encontrar (senha ou email errados)
                $this->viewUsuario->sendResponse(['message' => 'Usuario ou senha incorretos'], 401);
        }
            } else {
                $this->viewUsuario->sendResponse(['message' => 'Dados incompletos'], 400);
            }
        }
    }
?>