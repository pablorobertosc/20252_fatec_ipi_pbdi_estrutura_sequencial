-- 1.7 Escreva um programa que gere um inteiro que representa o ano de nascimento de uma
-- pessoa no intervalo [1980, 2000] e gere um inteiro que representa o ano atual no intervalo
-- [2010, 2020]. O programa deve exibir a idade da pessoa em anos. Desconsidere detalhes
-- envolvendo dias, meses, anos bissextos etc.
DO $$
DECLARE
    ano_nasc INTEGER;
    ano_atual INTEGER;
    idade INTEGER;
BEGIN
    ano_nasc := 1980 + floor(random() * 21)::INT; 
    ano_atual := 2010 + floor(random() * 11)::INT; 
    idade := ano_atual - ano_nasc;
    RAISE NOTICE 'Ano de nascimento: %, Ano atual: %, Idade: % anos', ano_nasc, ano_atual, idade;
END;
$$;


-- 1.6 Faça um programa que gere medidas reais de um terreno retangular. Gere também um
-- valor real no intervalo [60, 70] que representa o preço por metro quadrado. O programa deve
-- exibir o valor total do terreno.
-- DO $$
-- DECLARE
--     comprimento NUMERIC(5,2);
--     largura NUMERIC(5,2);
--     preco_m2 NUMERIC(5,2);
--     area_terreno NUMERIC(10,2);
--     valor_total NUMERIC(10,2);
-- BEGIN
--     comprimento := 1 + random() * 9;
--     largura := 1 + random() * 9;
--     preco_m2 := 60 + random() * 10;  -- [60, 70]
--     area_terreno := comprimento * largura;
--     valor_total := area_terreno * preco_m2;

--     RAISE NOTICE 'Terreno: %x% = % m² | Preço/m² = R$% | Valor total = R$%',
--         comprimento, largura, area_terreno, preco_m2, valor_total;
-- END;
-- $$;


-- 1.5 Faça um programa que gere um número inteiro e mostre a raiz cúbica de seu antecessor
-- e a raiz quadrada de seu sucessor.
-- DO $$
-- DECLARE
--     n1 INTEGER;
--     antecessor INTEGER;
--     sucessor INTEGER;
-- BEGIN
--     n1 := floor(random() * 100 + 1)::INT;  -- [1, 100]
--     antecessor := n1 - 1;
--     sucessor := n1 + 1;

--     RAISE NOTICE 'Número: % | Raiz cúbica(antecessor=%) = %, Raiz quadrada(sucessor=%) = %',
--         n1, antecessor, power(antecessor, 1.0/3), sucessor, |/sucessor;
-- END;
-- $$;



-- 1.4 Faça um programa que gere três valores reais a, b, e c e mostre o valor de delta: aquele
-- que calculamos para chegar às potenciais raízes de uma equação do segundo grau.
-- DO $$
-- DECLARE
--     num_a NUMERIC(5,2);
--     num_b NUMERIC(5,2);
--     num_c NUMERIC(5,2);
--     delta NUMERIC(10,2);
-- BEGIN
--     num_a := 1 + random() * 9;
--     num_b := 1 + random() * 9;
--     num_c := 1 + random() * 9;
--     delta := num_b^2 - 4*num_a*num_c;
--     RAISE NOTICE 'a = %, b = %, c = % -> delta = %', num_a, num_b, num_c, delta;
-- END;
-- $$;



-- -- 1.3 Faça um programa que gere um valor real no intervalo [20, 30] que representa uma
-- -- temperatura em graus Celsius. Faça a conversão para Fahrenheit e exiba.

-- DO $$
-- DECLARE
--   temp_c NUMERIC(5,2);
--   temp_f NUMERIC(5,2);
-- BEGIN
--   temp_c := 20 + random() * 10; 
--   temp_f := (temp_c * 9/5) + 32;
--   RAISE NOTICE 'Temperatura: % °C = % °F', temp_c, temp_f;
-- END;
-- $$;



-- 1.2. Faça um programa que gere um valor real e o exiba.
-- DO $$
-- DECLARE
--   n1 NUMERIC(5,2);
-- BEGIN
--   n1 := 1 + random() * 9; 
--   RAISE NOTICE 'Valor real gerado: %', n1;
-- END;
-- $$;



-- 1.1 Faça um programa que gere um valor inteiro e o exiba.
-- DO $$
-- DECLARE
--     n1 INTEGER;
-- BEGIN
--     n1 := floor(random() * 100 + 1)::INT; 
--     RAISE NOTICE 'Valor inteiro gerado: %', n1;
-- END;
-- $$;


-- Bloco de Código 2.6.1
-- DO $$
-- DECLARE
--     n1 NUMERIC(5, 2);
--     n2 INTEGER;
--     limite_inferior INTEGER := 5;
--     limite_superior INTEGER := 17;
-- BEGIN
--   n2 := limite_inferior + floor(random() * (limite_superior  - limite_inferior + 1))::int;
--     RAISE NOTICE '% <= % <= %', limite_inferior, n2, limite_superior;  
--     n2 := 4 + floor(random() * 6)::INT;
--     RAISE NOTICE '4 <= % <= 9', n2;
--   n2 := floor(random() * 10 + 1)::INT;
--     RAISE NOTICE '1 <= % <= 10 ', n2;
--   n2 := floor(random() * 10)::INT;
--     RAISE NOTICE '0 <= % <= 9', n2;
--   n1 := random() * 10;
--     RAISE NOTICE '0 <= % < 10', n1;
--     n1 := random();
--     RAISE NOTICE '0 <= % < 1', n1;
-- END;
-- $$



-- Bloco de Código 2.5.1
-- DO $$
-- DECLARE
--     n1 INTEGER :=5;
--     n2 INTEGER :=2;
--     n3 NUMERIC(5,2) :=5;
--     n4 INTEGER :=5;
-- BEGIN
--     RAISE NOTICE '|/% = %',n1, |/n1;
--       --  5 % 2 = 1
--     RAISE NOTICE '% %% % = %', n1, n2, n1 % n2;
--     RAISE NOTICE '% / % = %', n1, n2, n1 / n2;
--     RAISE NOTICE '% / % = %', n3, n2, n3 / n2;
-- END;
-- $$


-- Bloco de Código 2.4.1
-- DO $$
-- DECLARE
--     codigo INTEGER :=1;
--     nome_completo VARCHAR(200) := 'Joao Santos';
--     salario NUMERIC (10,2) :=20.5;
-- BEGIN
--     RAISE NOTICE 'Meu codigo e %, me chamo % e meu salario e %', codigo, nome_completo, salario;
-- END;
-- $$




--Bloco de Código 2.3.1
--DO $$
--DECLARE
--BEGIN
--    RAISE NOTICE '% + % = %', 6, 7, 6 + 7;
--END;
--$$


-- Bloco de Código 2.2.5
--DO
--$$
--BEGIN
--    RAISE NOTICE 'Meu primeiro Bloco anônimo!!';
--END;
--$$

