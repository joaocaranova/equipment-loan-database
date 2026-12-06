/* Trabalho realizado por: João Cara Nova e Kushal Danai
AICD | Bases de Comunicação de Dados | Ficheiro 2 */

USE lab;

/* Q1 - INNER JOIN
Interpretação: Esta consulta permite ver a que departamento pertence cada equipamento,
mostrando apenas equipamentos que têm uma correspondência válida na tabela departamentos. */
SELECT
    e.eq_id,
    e.eq_nome,
    e.eq_tipo,
    e.eq_estado,
    d.dep_nome AS departamento
FROM g3_equipamentos e
INNER JOIN departamentos d
    ON e.eq_dep_id = d.dep_id
ORDER BY e.eq_id;


/* Q2 - LEFT JOIN
Interpretação: Esta consulta mostra todos os equipamentos, mesmo que ainda não tenham
empréstimos associados, permitindo comparar equipamentos utilizados e não utilizados. */
SELECT
    e.eq_id,
    e.eq_nome,
    e.eq_tipo,
    emp.emp_id,
    emp.emp_data_inicio,
    emp.emp_data_fim_prev
FROM g3_equipamentos e
LEFT JOIN g3_emprestimos emp
    ON e.eq_id = emp.emp_eq_id
ORDER BY e.eq_id, emp.emp_data_inicio;


/* Q3 - RIGHT JOIN
Interpretação: Esta consulta usa RIGHT JOIN para garantir que todos os equipamentos aparecem,
mesmo quando não existem empréstimos relacionados com eles. */
SELECT
    e.eq_id,
    e.eq_nome,
    emp.emp_id,
    emp.emp_data_inicio
FROM g3_emprestimos emp
RIGHT JOIN g3_equipamentos e
    ON emp.emp_eq_id = e.eq_id
ORDER BY e.eq_id, emp.emp_id;


/* Q4 - IS NULL
Interpretação: Esta consulta identifica os equipamentos que ainda não foram emprestados
ou afetados a nenhuma unidade curricular. */
SELECT
    e.eq_id,
    e.eq_nome,
    e.eq_tipo,
    e.eq_estado
FROM g3_equipamentos e
LEFT JOIN g3_emprestimos emp
    ON e.eq_id = emp.emp_eq_id
WHERE emp.emp_id IS NULL;


/* Q5 - ORDER BY + LIMIT
Interpretação: Esta consulta apresenta os cinco primeiros empréstimos por ordem cronológica,
permitindo perceber quais foram as primeiras afetações registadas. */
SELECT
    emp_id,
    emp_eq_id,
    emp_pla_cur_id,
    emp_pla_dis_id,
    emp_data_inicio,
    emp_data_fim_prev,
    emp_quantidade
FROM g3_emprestimos
ORDER BY emp_data_inicio ASC
LIMIT 5;


/* Q6 - Consulta com 3 ou mais tabelas
Interpretação: Esta consulta junta empréstimos, equipamentos, plano de estudos, cursos
e disciplinas, permitindo perceber que equipamento foi usado em que curso e disciplina. */
SELECT
    emp.emp_id,
    e.eq_nome,
    c.cur_nome AS curso,
    d.dis_nome AS disciplina,
    p.pla_semestre AS semestre,
    emp.emp_data_inicio,
    emp.emp_data_fim_prev,
    emp.emp_quantidade
FROM g3_emprestimos emp
INNER JOIN g3_equipamentos e
    ON emp.emp_eq_id = e.eq_id
INNER JOIN planoestudos p
    ON emp.emp_pla_cur_id = p.pla_cur_id
   AND emp.emp_pla_dis_id = p.pla_dis_id
INNER JOIN cursos c
    ON p.pla_cur_id = c.cur_id
INNER JOIN disciplinas d
    ON p.pla_dis_id = d.dis_id
ORDER BY c.cur_nome, d.dis_nome, emp.emp_data_inicio;


/* Q7 - Consulta com função DATEDIFF
Interpretação: Esta consulta calcula a duração prevista de cada empréstimo em dias,
ajudando a analisar durante quanto tempo cada equipamento fica afetado. */
SELECT
    emp.emp_id,
    e.eq_nome,
    emp.emp_data_inicio,
    emp.emp_data_fim_prev,
    DATEDIFF(emp.emp_data_fim_prev, emp.emp_data_inicio) AS dias_previstos
FROM g3_emprestimos emp
INNER JOIN g3_equipamentos e
    ON emp.emp_eq_id = e.eq_id
ORDER BY dias_previstos DESC, emp.emp_data_inicio;


/* Q8 - COUNT
Interpretação: Esta consulta conta quantos empréstimos existem por tipo de equipamento,
permitindo perceber que categorias são mais utilizadas. */
SELECT
    e.eq_tipo,
    COUNT(emp.emp_id) AS total_emprestimos
FROM g3_equipamentos e
LEFT JOIN g3_emprestimos emp
    ON e.eq_id = emp.emp_eq_id
GROUP BY e.eq_tipo
ORDER BY total_emprestimos DESC;


/* Q9 - SUM
Interpretação: Esta consulta soma a quantidade total de equipamentos afetados a cada curso,
permitindo comparar a utilização total por curso. */
SELECT
    c.cur_nome AS curso,
    SUM(emp.emp_quantidade) AS total_quantidade_emprestada
FROM g3_emprestimos emp
INNER JOIN cursos c
    ON emp.emp_pla_cur_id = c.cur_id
GROUP BY c.cur_nome
ORDER BY total_quantidade_emprestada DESC;


/* Q10 - AVG
Interpretação: Esta consulta calcula a média de quantidade emprestada por tipo de equipamento,
mostrando se existem tipos normalmente requisitados em maior número. */
SELECT
    e.eq_tipo,
    ROUND(AVG(emp.emp_quantidade), 2) AS media_quantidade
FROM g3_emprestimos emp
INNER JOIN g3_equipamentos e
    ON emp.emp_eq_id = e.eq_id
GROUP BY e.eq_tipo
ORDER BY media_quantidade DESC;


/* Q11 - GROUP BY + HAVING
Interpretação: Esta consulta mostra apenas os cursos com três ou mais empréstimos registados,
permitindo identificar os cursos com maior utilização de equipamentos. */
SELECT
    c.cur_nome AS curso,
    COUNT(emp.emp_id) AS total_emprestimos
FROM g3_emprestimos emp
INNER JOIN cursos c
    ON emp.emp_pla_cur_id = c.cur_id
GROUP BY c.cur_nome
HAVING COUNT(emp.emp_id) >= 3
ORDER BY total_emprestimos DESC;

/* Q12 - Equipamentos em manutenção
Interpretação: Esta consulta permite identificar os equipamentos que não estão disponíveis
para utilização, sendo útil para controlo de manutenção e planeamento de recursos. */
SELECT
    eq_id,
    eq_nome,
    eq_tipo,
    eq_estado
FROM g3_equipamentos
WHERE eq_estado = 'manutenção';

/* Q13 - Total de equipamentos por departamento
Interpretação: Esta consulta permite perceber que departamentos concentram mais equipamentos,
ajudando a analisar a distribuição dos recursos laboratoriais. */
SELECT
    d.dep_nome AS departamento,
    COUNT(e.eq_id) AS total_equipamentos
FROM departamentos d
LEFT JOIN g3_equipamentos e
    ON d.dep_id = e.eq_dep_id
GROUP BY d.dep_nome
ORDER BY total_equipamentos DESC;

/* Q14 - Equipamentos mais utilizados
Interpretação: Esta consulta permite identificar quais os equipamentos com maior número
de empréstimos, ajudando a perceber os recursos mais procurados. */
SELECT
    e.eq_nome,
    e.eq_tipo,
    COUNT(emp.emp_id) AS total_emprestimos,
    SUM(emp.emp_quantidade) AS quantidade_total
FROM g3_equipamentos e
LEFT JOIN g3_emprestimos emp
    ON e.eq_id = emp.emp_eq_id
GROUP BY e.eq_id, e.eq_nome, e.eq_tipo
ORDER BY total_emprestimos DESC, quantidade_total DESC;

/* Q15 - Utilização de equipamentos por disciplina
Interpretação: Esta consulta mostra que disciplinas receberam equipamentos e em que quantidade,
permitindo perceber que unidades curriculares dependem mais destes recursos. */
SELECT
    d.dis_nome AS disciplina,
    COUNT(emp.emp_id) AS total_emprestimos,
    SUM(emp.emp_quantidade) AS quantidade_total
FROM g3_emprestimos emp
INNER JOIN disciplinas d
    ON emp.emp_pla_dis_id = d.dis_id
GROUP BY d.dis_nome
ORDER BY quantidade_total DESC;

/* Q16 - Cursos sem empréstimos associados
Interpretação: Esta consulta permite identificar cursos que existem na base de dados,
mas que não têm qualquer empréstimo de equipamento registado no projeto. */
SELECT
    c.cur_id,
    c.cur_nome
FROM cursos c
LEFT JOIN g3_emprestimos emp
    ON c.cur_id = emp.emp_pla_cur_id
WHERE emp.emp_id IS NULL;

/* Q17 - Empréstimos organizados por departamento responsável pelo equipamento
Interpretação: Esta consulta permite perceber que departamentos são responsáveis pelos
equipamentos mais usados nos empréstimos registados. */
SELECT
    dep.dep_nome AS departamento,
    COUNT(emp.emp_id) AS total_emprestimos,
    SUM(emp.emp_quantidade) AS quantidade_total_emprestada
FROM g3_emprestimos emp
INNER JOIN g3_equipamentos e
    ON emp.emp_eq_id = e.eq_id
INNER JOIN departamentos dep
    ON e.eq_dep_id = dep.dep_id
GROUP BY dep.dep_nome
ORDER BY total_emprestimos DESC;