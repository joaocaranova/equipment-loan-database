/* Trabalho realizado por: João Cara Nova e Kushal Danai
AICD | Bases de Comunicação de Dados | Ficheiro 1 */

USE lab;

DROP TABLE IF EXISTS g3_emprestimos;
DROP TABLE IF EXISTS g3_equipamentos;

CREATE TABLE g3_equipamentos (
    eq_id INT NOT NULL AUTO_INCREMENT,
    eq_nome VARCHAR(60) NOT NULL,
    eq_tipo VARCHAR(30) NOT NULL,
    eq_estado VARCHAR(20) NOT NULL DEFAULT 'disponível',
    eq_dep_id INT NOT NULL,

    PRIMARY KEY (eq_id),

    UNIQUE (eq_nome),

    CHECK (eq_tipo IN ('medição', 'rede', 'computação', 'sensor')),
    CHECK (eq_estado IN ('disponível', 'manutenção', 'emprestado')),

    CONSTRAINT fk_g3_equipamentos_departamentos
        FOREIGN KEY (eq_dep_id)
        REFERENCES departamentos(dep_id)
);

CREATE TABLE g3_emprestimos (
    emp_id INT NOT NULL AUTO_INCREMENT,
    emp_eq_id INT NOT NULL,
    emp_pla_cur_id INT NOT NULL,
    emp_pla_dis_id INT NOT NULL,
    emp_data_inicio DATE NOT NULL,
    emp_data_fim_prev DATE NOT NULL,
    emp_quantidade INT NOT NULL DEFAULT 1,

    PRIMARY KEY (emp_id),

    CHECK (emp_quantidade > 0),
    CHECK (emp_data_fim_prev >= emp_data_inicio),

    UNIQUE (emp_eq_id, emp_pla_cur_id, emp_pla_dis_id, emp_data_inicio),

    CONSTRAINT fk_g3_emprestimos_equipamentos
        FOREIGN KEY (emp_eq_id)
        REFERENCES g3_equipamentos(eq_id),

    CONSTRAINT fk_g3_emprestimos_planoestudos
        FOREIGN KEY (emp_pla_cur_id, emp_pla_dis_id)
        REFERENCES planoestudos(pla_cur_id, pla_dis_id)
);

INSERT INTO g3_equipamentos (eq_nome, eq_tipo, eq_estado, eq_dep_id)
VALUES
('Osciloscópio Tek 1', 'medição', 'disponível', 3),
('Osciloscópio Tek 2', 'medição', 'disponível', 3),
('Kit Redes 1', 'rede', 'disponível', 1),
('Kit Redes 2', 'rede', 'disponível', 1),
('Laptop IA 1', 'computação', 'disponível', 2),
('Laptop IA 2', 'computação', 'disponível', 2),
('Câmara Térmica', 'sensor', 'manutenção', 3),
('Router Lab', 'rede', 'disponível', 1);

INSERT INTO g3_emprestimos
(emp_eq_id, emp_pla_cur_id, emp_pla_dis_id, emp_data_inicio, emp_data_fim_prev, emp_quantidade)
VALUES
(1, 3, 11, '2025-11-03', '2025-11-10', 1),
(1, 4, 12, '2025-11-12', '2025-11-19', 1),
(2, 3, 1, '2025-11-04', '2025-11-11', 1),
(2, 3, 11, '2025-11-13', '2025-11-20', 1),
(3, 1, 1, '2025-11-05', '2025-11-12', 2),
(3, 1, 4, '2025-11-14', '2025-11-21', 1),
(4, 2, 1, '2025-11-06', '2025-11-13', 1),
(4, 2, 4, '2025-11-17', '2025-11-24', 1),
(5, 2, 8, '2025-11-07', '2025-11-14', 1),
(5, 2, 10, '2025-11-18', '2025-11-25', 1),
(6, 1, 2, '2025-11-10', '2025-11-17', 1),
(6, 1, 7, '2025-11-19', '2025-11-26', 1),
(8, 1, 3, '2025-11-11', '2025-11-18', 1),
(8, 1, 5, '2025-11-20', '2025-11-27', 1);