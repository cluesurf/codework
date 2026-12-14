CREATE salary SET department = "Eng", amount = 100;
CREATE salary SET department = "Eng", amount = 140;
CREATE salary SET department = "Ops", amount = 90;
CREATE salary SET department = "Ops", amount = 110;

SELECT * FROM (
  SELECT
    department,
    count() AS headcount,
    math::sum(amount) AS total_salary
  FROM salary
  GROUP BY department
) WHERE total_salary > 200;
