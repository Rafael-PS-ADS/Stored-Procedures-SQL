-- Remove a procedure se já existir antes de criar
DROP PROCEDURE IF EXISTS calcular_media_notas;

-- Cria o banco de dados (sem aspas)
CREATE DATABASE IF NOT EXISTS exercicio_notas;

-- Seleciona o banco de dados (sem aspas)
USE exercicio_notas;

-- Altera o delimitador
DELIMITER $$

-- Cria a stored procedure (sem aspas no nome)
CREATE PROCEDURE calcular_media_notas(
    IN nota1 DECIMAL(4, 2),
    IN nota2 DECIMAL(4, 2),
    IN nota3 DECIMAL(4, 2),
    IN nota4 DECIMAL(4, 2),
    OUT media_final DECIMAL(4, 2)
)
BEGIN
    -- Declara uma variável interna para a soma das notas
    DECLARE soma_notas DECIMAL(5, 2);

    -- Verifica se alguma nota está fora do limite
    IF nota1 < 0 OR nota1 > 10 OR
       nota2 < 0 OR nota2 > 10 OR
       nota3 < 0 OR nota3 > 10 OR
       nota4 < 0 OR nota4 > 10 THEN
        
        SET media_final = NULL;
        SELECT 'ERRO: Uma ou mais notas estão fora do intervalo de 0 a 10.' AS Aviso;
    
    ELSE
        -- Efetuar os cálculos: Calcular a média
        SET soma_notas = nota1 + nota2 + nota3 + nota4;
        SET media_final = soma_notas / 4;
    
        -- Exibir a Média final
        SELECT 
            nota1 AS `Nota 1`, 
            nota2 AS `Nota 2`, 
            nota3 AS `Nota 3`, 
            nota4 AS `Nota 4`,
            media_final AS `Média Final`;
    END IF;
END$$

-- Retorna o delimitador para o padrão
DELIMITER ;

-- TESTES DA PROCEDURE

-- Declara uma variável de sessão no MySQL para armazenar o resultado de saída
SET @resultado_media = 0;

-- Exemplo 1: Chamada da procedure com notas válidas (8.0, 7.5, 9.0, 6.5)
CALL calcular_media_notas(8.0, 7.5, 9.0, 6.5, @resultado_media);

-- Exibe o valor da variável de saída
SELECT @resultado_media AS `Resultado da Média Final (Variável de Sessão)`;

-- Exemplo 2: Chamada com notas inválidas (para testar a condição de 0 a 10)
SET @resultado_media = 0; -- Reinicia a variável
CALL calcular_media_notas(5.0, 11.0, 8.0, 7.0, @resultado_media);

-- Exibe o valor da variável de saída (deverá ser NULL)
SELECT @resultado_media AS `Resultado da Média Final (Notas Inválidas)`;

-- Exemplo 3: Mais testes
SET @resultado_media = 0;
CALL calcular_media_notas(10.0, 9.5, 8.5, 7.0, @resultado_media);
SELECT @resultado_media AS `Média - Teste 3`;

SET @resultado_media = 0;
CALL calcular_media_notas(0.0, 5.0, 7.5, 10.0, @resultado_media);
SELECT @resultado_media AS `Média - Teste 4`;