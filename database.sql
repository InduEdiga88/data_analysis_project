CREATE DATABASE union_budget;
USE union_budget;

CREATE TABLE budget_data (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fiscal_year VARCHAR(10),
    sector VARCHAR(100),
    ministry VARCHAR(150),
    allocation_amount DECIMAL(15,2)
);

INSERT INTO budget_data (fiscal_year, sector, ministry, allocation_amount)
VALUES
('2021-22', 'Renewable Energy', 'MNRE', 57500),
('2022-23', 'EV Industry', 'Heavy Industries', 80000),
('2023-24', 'Healthcare', 'Health Ministry', 89000);

SELECT fiscal_year, SUM(allocation_amount) AS total_allocation
FROM budget_data
GROUP BY fiscal_year;

SELECT sector, SUM(allocation_amount) AS sector_total
FROM budget_data
GROUP BY sector
ORDER BY sector_total DESC;
