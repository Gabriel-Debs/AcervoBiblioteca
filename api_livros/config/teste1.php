<?php
require_once 'db.php';

try{
    $database = new Database();
    $db = $database-> getConnection();
    if($db){
        echo"Sucesso: A ponte com o Banco de Dados funcionou.<br>";
    }   
}catch(Exception $e){
    echo "Erro: Algo deu errado na tentaiva de conexão.<br>";
}
    $stmt = $db->query("select id_livro, titulo, autor, descricao FROM Livros");
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        echo "ID: " . $row['id_livro'] . "<br>";
        echo "Título: " . $row['titulo'] . "<br>";
        echo "Autor: " . $row['autor'] . "<br><hr>";
    }

?>