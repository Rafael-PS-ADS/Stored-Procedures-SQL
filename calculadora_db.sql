USE calculadora_db;

DROP PROCEDURE IF EXISTS Calculadora;

DELIMITER $$

CREATE PROCEDURE Calculadora (
    IN operacao CHAR(1),       
    IN num1 DECIMAL(10, 2),    
    IN num2 DECIMAL(10, 2)    
)
BEGIN

    DECLARE resultado DECIMAL(10, 2);


    IF operacao = '+' THEN
        SET resultado = num1 + num2;
    
    ELSEIF operacao = '-' THEN
        SET resultado = num1 - num2;
        
    ELSEIF operacao = '*' THEN
        SET resultado = num1 * num2;
        
    ELSEIF operacao = '/' THEN

        IF num2 <> 0 THEN
            SET resultado = num1 / num2;
        ELSE

            SET resultado = NULL;
            SELECT 'ERRO: Divisão por zero não é permitida.' AS Resultado;
        END IF;
        
    ELSE

        SET resultado = NULL;
        SELECT 'ERRO: Operação inválida. Use apenas +, -, * ou /.' AS Resultado;
    
    END IF;


    IF resultado IS NOT NULL THEN
        SELECT CONCAT(num1, ' ', operacao, ' ', num2, ' = ') AS Expressao, 
               resultado AS Resultado;
    END IF;

END$$


DELIMITER ;


CALL Calculadora('+', 5, 3);


CALL Calculadora('-', 10.0, 4.5);


CALL Calculadora('*', 7, 2);


CALL Calculadora('/', 20, 4);


CALL Calculadora('/', 10, 0);
