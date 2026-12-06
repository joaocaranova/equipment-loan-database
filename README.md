# Equipment & Loan Management Database

![SQL](https://img.shields.io/badge/SQL-132538?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-00858A?style=for-the-badge&logo=mysql&logoColor=white)
![Relational Databases](https://img.shields.io/badge/Relational_Databases-132538?style=for-the-badge)
![Data Analysis](https://img.shields.io/badge/Data_Analysis-00858A?style=for-the-badge)

## Project Overview

Academic group project developed at IPLUSO — Instituto Politécnico da Lusofonia, as part of the Higher Professional Technical Course in IT Applications for Data Science.

The project focuses on relational database modelling and SQL analysis for the management of laboratory equipment and loans within an academic institution.

Its main objective is to support resource management by analysing equipment availability, loan activity and usage across departments, courses and subjects.

## Database Overview

- 8 database tables
- 2 newly developed tables
- 8 equipment records
- 14 loan records
- 17 documented SQL queries
- Fictional academic data

## Database Structure

| Table | Description |
|---|---|
| g3_equipamentos | Equipment inventory |
| g3_emprestimos | Equipment loan records |
| departamentos | Academic departments |
| cursos | Academic courses |
| disciplinas | Academic subjects |
| planoestudos | Study plans |
| alunos | Fictional student records |
| inscricoes | Academic enrolments |

The two equipment and loan tables were developed by the project team and integrated into the existing academic database.

## SQL Queries

| No. | Analysis |
|---|---|
| Q01 | Equipment and associated departments |
| Q02 | All equipment and associated loans using LEFT JOIN |
| Q03 | Equipment and loans using RIGHT JOIN |
| Q04 | Equipment without loan records |
| Q05 | First five chronological loan records |
| Q06 | Multi-table analysis across five tables |
| Q07 | Expected loan duration using DATEDIFF |
| Q08 | Number of loans by equipment type |
| Q09 | Total quantities borrowed by course |
| Q10 | Average loan quantity by equipment type |
| Q11 | Courses with three or more loans |
| Q12 | Equipment under maintenance |
| Q13 | Equipment distribution by department |
| Q14 | Most frequently borrowed equipment |
| Q15 | Equipment usage by academic subject |
| Q16 | Courses without equipment loans |
| Q17 | Loan activity by responsible department |

## Skills Demonstrated

- Relational Database Modelling
- SQL Query Development
- Data Integrity and Validation
- Primary and Foreign Keys
- Composite Keys
- UNIQUE and CHECK Constraints
- INNER, LEFT and RIGHT JOIN
- Multi-table Queries
- Data Filtering and Sorting
- Aggregation Functions: COUNT, SUM and AVG
- GROUP BY and HAVING
- Date Manipulation
- Resource Usage Analysis

## Repository Contents

| File | Description |
|---|---|
| lab_export.sql | Complete MySQL database export |
| projeto_grupo3_ficheiro1.sql | Equipment and loan table creation, constraints and data insertion |
| projeto_grupo3_ficheiro2.sql | 17 SQL queries with documented interpretations |

## How to Run

1. Set up a compatible MySQL server in a separate test environment.
2. Import `lab_export.sql` to restore the complete database.
3. Execute `projeto_grupo3_ficheiro2.sql` to explore the 17 SQL queries.

The database export already includes the equipment and loan tables populated with sample data. Executing the first project script is therefore optional and will recreate those two tables.

**Note:** The original export includes GTID and binary logging settings, which may require additional privileges or adjustments depending on the MySQL environment. The scripts also contain DROP TABLE statements, so they should not be executed against a production database.

## Language

The original SQL scripts, comments and query interpretations are written in European Portuguese (PT-PT).

All original project files have been preserved. This README provides an English overview for international accessibility.

## Authors

- João Cara Nova
- Kushal Danai

Academic Group Project — IPLUSO

[LinkedIn — João Cara Nova](https://www.linkedin.com/in/joaocaranova) · [GitHub](https://github.com/joaocaranova)
