---Ejercicio 1
DO $$
BEGIN
    FOR i IN 1..20 LOOP
        IF i % 2 = 0 THEN
            RAISE NOTICE 'El número % es par', i;
        END IF;
    END LOOP;
END $$;

---Ejercicio 2
DO $$
DECLARE
    contador INT := 0;
BEGIN
    FOR i IN 1..25 LOOP
        IF i > 10 THEN
            contador := contador + 1;
        END IF;
    END LOOP;
    RAISE NOTICE 'Hay % números mayores a 10', contador;
END $$;

---Ejercicio 3
DO $$
BEGIN
    FOR n IN -5..5 LOOP
        IF n > 0 THEN
            RAISE NOTICE '% es positivo', n;
        ELSIF n < 0 THEN
            RAISE NOTICE '% es negativo', n;
        ELSE
            RAISE NOTICE '% es cero', n;
        END IF;
    END LOOP;
END $$;

---Ejercicio 4
DO $$
DECLARE
    suma INT := 0;
BEGIN
    FOR i IN 1..15 LOOP
        IF i % 2 <> 0 THEN
            suma := suma + i;
        END IF;
    END LOOP;
    RAISE NOTICE 'La suma de los impares es: %', suma;
END $$;

---Ejercicio 5
DO $$
DECLARE
    palabra TEXT := 'postgresql';
    letra TEXT;
    vocales INT := 0;
BEGIN
    FOR i IN 1..LENGTH(palabra) LOOP
        letra := SUBSTRING(palabra FROM i FOR 1);
        IF letra IN ('a', 'e', 'i', 'o', 'u') THEN
            vocales := vocales + 1;
        END IF;
    END LOOP;
    RAISE NOTICE 'La palabra "%" tiene % vocales', palabra, vocales;
END $$;

---Ejercicio 6
DO $$
DECLARE
    buscado INT := 14;
BEGIN
    FOR i IN 1..20 LOOP
        IF i = buscado THEN
            RAISE NOTICE '¡El número % fue encontrado en el rango!', buscado;
        END IF;
    END LOOP;
END $$;

---Ejercicio 7
DO $$
BEGIN
    FOR i IN 1..15 LOOP
        IF i % 3 = 0 AND i % 5 = 0 THEN
            RAISE NOTICE 'FizzBuzz';
        ELSIF i % 3 = 0 THEN
            RAISE NOTICE 'Fizz';
        ELSIF i % 5 = 0 THEN
            RAISE NOTICE 'Buzz';
        ELSE
            RAISE NOTICE '%', i;
        END IF;
    END LOOP;
END $$;

---Ejercicio 8
DO $$
BEGIN
    FOR nota IN 1..10 LOOP
        IF nota >= 7 THEN
            RAISE NOTICE 'Nota %: Aprobado', nota;
        ELSE
            RAISE NOTICE 'Nota %: Reprobado', nota;
        END IF;
    END LOOP;
END $$;

---Ejercicio 9
DO $$
DECLARE
    numero INT := 36;
BEGIN
    FOR i IN 1..numero LOOP
        IF numero % i = 0 THEN
            RAISE NOTICE '% es divisor de %', i, numero;
        END IF;
    END LOOP;
END $$;

---Ejercicio 10
DO $$
DECLARE
    total INT := 0;
BEGIN
    FOR i IN 1..30 LOOP
        IF i % 3 = 0 THEN
            total := total + i;
        END IF;
    END LOOP;
    RAISE NOTICE 'Suma de múltiplos de 3: %', total;
END $$;

---Ejercicio 11
DO $$
DECLARE
    i INT := 1;
BEGIN
    WHILE i <= 10 LOOP
        RAISE NOTICE 'Número: %', i;
        i := i + 1;
    END LOOP;
END $$;

---Ejercicio 12
DO $$
DECLARE
    contador INT := 10;
BEGIN
    WHILE contador >= 1 LOOP
        RAISE NOTICE '%...', contador;
        contador := contador - 1;
    END LOOP;
    RAISE NOTICE '¡Despegue!';
END $$;

---Ejercicio 13
DO $$
DECLARE
    mult INT := 1;
BEGIN
    WHILE mult <= 10 LOOP
        RAISE NOTICE '5 x % = %', mult, (5 * mult);
        mult := mult + 1;
    END LOOP;
END $$;

---Ejercicio 14
DO $$
DECLARE
    potencia INT := 1;
BEGIN
    WHILE potencia < 100 LOOP
        RAISE NOTICE 'Potencia: %', potencia;
        potencia := potencia * 2;
    END LOOP;
END $$;

---Ejercicio 15
DO $$
DECLARE
    n INT := 1;
    suma INT := 0;
BEGIN
    WHILE n <= 10 LOOP
        suma := suma + n;
        n := n + 1;
    END LOOP;
    RAISE NOTICE 'La suma del 1 al 10 es: %', suma;
END $$;

---Ejercicio 16
DO $$
DECLARE
    a INT := 10;
    b INT := 5;
    op CHAR := '*';
BEGIN
    CASE op
        WHEN '+' THEN RAISE NOTICE 'Suma: %', a + b;
        WHEN '-' THEN RAISE NOTICE 'Resta: %', a - b;
        WHEN '*' THEN RAISE NOTICE 'Multiplicación: %', a * b;
        WHEN '/' THEN RAISE NOTICE 'División: %', a / b;
        ELSE RAISE NOTICE 'Operación no válida';
    END CASE;
END $$;

---Ejercicio 17
DO $$
DECLARE
    dia TEXT := 'sabado';
BEGIN
    CASE dia
        WHEN 'lunes', 'martes', 'miercoles', 'jueves', 'viernes' THEN
            RAISE NOTICE 'Es un día laboral';
        WHEN 'sabado', 'domingo' THEN
            RAISE NOTICE 'Es fin de semana';
        ELSE
            RAISE NOTICE 'Día no reconocido';
    END CASE;
END $$;

---Ejercicio 18
DO $$
DECLARE
    nota CHAR := 'B';
BEGIN
    CASE nota
        WHEN 'A' THEN RAISE NOTICE 'Excelente';
        WHEN 'B' THEN RAISE NOTICE 'Muy bien';
        WHEN 'C' THEN RAISE NOTICE 'Suficiente';
        WHEN 'D' THEN RAISE NOTICE 'Insuficiente';
        WHEN 'F' THEN RAISE NOTICE 'Reprobado';
        ELSE RAISE NOTICE 'Calificación inválida';
    END CASE;
END $$;

---Ejercicio 19
DO $$
DECLARE
    temperatura INT := 28;
BEGIN
    CASE
        WHEN temperatura < 10 THEN RAISE NOTICE 'Clima frío';
        WHEN temperatura BETWEEN 10 AND 25 THEN RAISE NOTICE 'Clima templado';
        WHEN temperatura > 25 THEN RAISE NOTICE 'Clima caluroso';
        ELSE RAISE NOTICE 'Temperatura inválida';
    END CASE;
END $$;

---Ejercicio 20
DO $$
DECLARE
    mes INT := 12;
BEGIN
    CASE mes
        WHEN 1 THEN RAISE NOTICE 'Enero';
        WHEN 2 THEN RAISE NOTICE 'Febrero';
        WHEN 3 THEN RAISE NOTICE 'Marzo';
        WHEN 4 THEN RAISE NOTICE 'Abril';
        WHEN 5 THEN RAISE NOTICE 'Mayo';
        WHEN 6 THEN RAISE NOTICE 'Junio';
        WHEN 7 THEN RAISE NOTICE 'Julio';
        WHEN 8 THEN RAISE NOTICE 'Agosto';
        WHEN 9 THEN RAISE NOTICE 'Septiembre';
        WHEN 10 THEN RAISE NOTICE 'Octubre';
        WHEN 11 THEN RAISE NOTICE 'Noviembre';
        WHEN 12 THEN RAISE NOTICE 'Diciembre';
        ELSE RAISE NOTICE 'Número de mes inválido';
    END CASE;
END $$;