
-- ==========================================
-- SUBQUERIES IN MYSQL
-- ==========================================

-- 1. SINGLE ROW SUBQUERIES
-- ==========================================

-- 1. Display the employee who earns the highest salary
select * from employees
where salary = (select max(salary) from employees);

-- 2. Display the employee who earns the lowest salary
select * from employees
where salary = (select min(salary) from employees);

-- 3. Display employees whose salary is greater than average salary
select * from employees
where salary > (select avg(salary) from employees);

-- 4. Display employees whose salary is less than average salary
select * from employees
where salary < (select avg(salary) from employees);

-- 5. Display employee whose salary is equal to Rahul's salary
select * from employees
where salary = (select salary from employees where name = 'Rahul');

-- 6. Display employees whose salary is greater than Karthik's salary
select * from employees
where salary > (select salary from employees where name = 'Karthik');

-- 7. Display employees whose salary is less than Sneha's salary
select * from employees
where salary < (select salary from employees where name = 'Sneha');

-- 8. Display employees whose salary is greater than or equal to Priya's salary
select * from employees
where salary >= (select salary from employees where name = 'Priya');

-- 9. Display employee who earns the highest salary in department 2
select * from employees
where department_id = 2
and salary = (select max(salary) from employees where department_id = 2);

-- 10. Display employee who earns the lowest salary in department 1
select * from employees
where department_id = 1
and salary = (select min(salary) from employees where department_id = 1);

-- 11. Display employees whose salary is greater than average salary of department 1
select * from employees
where salary > (select avg(salary) from employees where department_id = 1);

-- 12. Display employees whose salary is less than average salary of department 2
select * from employees
where salary < (select avg(salary) from employees where department_id = 2);

-- 13. Display highest-paid employee in Rahul's department
select * from employees
where department_id = (select department_id from employees where name = 'Rahul')
and salary = (
    select max(salary) from employees
    where department_id = (select department_id from employees where name = 'Rahul')
);

-- 14. Display employees whose salary is greater than highest salary in department 3
select * from employees
where salary > (select max(salary) from employees where department_id = 3);

-- 15. Display employees whose salary is less than lowest salary in department 2
select * from employees
where salary < (select min(salary) from employees where department_id = 2);

-- 16. Display employee who earns the second-highest salary
select * from employees
where salary = (
    select max(salary) from employees
    where salary < (select max(salary) from employees)
);

-- 17. Display employee who earns the second-lowest salary
select * from employees
where salary = (
    select min(salary) from employees
    where salary > (select min(salary) from employees)
);


-- ==========================================
-- 2. MULTIPLE ROW SUBQUERIES
-- ==========================================

-- 18. Display employees who work in departments where employee salary is greater than 50000
select * from employees
where department_id in (
    select department_id from employees
    where salary > 50000
);

-- 19. Display employees whose salary matches any salary in department 2
select * from employees
where salary in (
    select salary from employees
    where department_id = 2
);

-- 20. Display employees who do not belong to department 1
select * from employees
where department_id not in (
    select department_id from employees
    where department_id = 1
);

-- 21. Display employees whose salary is greater than any salary in department 2
select * from employees
where salary > any (
    select salary from employees
    where department_id = 2
);

-- 22. Display employees whose salary is greater than all salaries in department 2
select * from employees
where salary > all (
    select salary from employees
    where department_id = 2
);

-- 23. Display employees whose salary is less than any salary in department 1
select * from employees
where salary < any (
    select salary from employees
    where department_id = 1
);

-- 24. Display employees whose salary is less than all salaries in department 2
select * from employees
where salary < all (
    select salary from employees
    where department_id = 2
);


-- ==========================================
-- 3. MULTIPLE COLUMN SUBQUERIES
-- ==========================================

-- 25. Display employees having the same department and salary as another employee
select * from employees
where (department_id, salary) in (
    select department_id, salary from employees
    group by department_id, salary
    having count(*) > 1
);

-- 26. Display employees whose department and salary match department 2 employees
select * from employees
where (department_id, salary) in (
    select department_id, salary from employees
    where department_id = 2
);


-- ==========================================
-- 4. CORRELATED SUBQUERIES
-- ==========================================

-- 27. Display employees whose salary is greater than their department average
select * from employees e
where salary > (
    select avg(salary) from employees
    where department_id = e.department_id
);

-- 28. Display employees who earn the highest salary in their department
select * from employees e
where salary = (
    select max(salary) from employees
    where department_id = e.department_id
);

-- 29. Display employees who earn the lowest salary in their department
select * from employees e
where salary = (
    select min(salary) from employees
    where department_id = e.department_id
);

-- 30. Display employees whose salary is greater than at least one employee in their department
select * from employees e
where salary > any (
    select salary from employees
    where department_id = e.department_id
    and id <> e.id
);

-- 31. Display employees who earn more than the average salary of their department
select * from employees e
where salary > (
    select avg(salary) from employees
    where department_id = e.department_id
);


-- ==========================================
-- 5. SUBQUERY IN FROM CLAUSE
-- ==========================================

-- 32. Display department-wise average salary
select department_id, avg_salary
from (
    select department_id, avg(salary) as avg_salary
    from employees
    group by department_id
) as department_average;

-- 33. Display department-wise highest salary
select department_id, max_salary
from (
    select department_id, max(salary) as max_salary
    from employees
    group by department_id
) as department_highest;

-- 34. Display department-wise lowest salary
select department_id, min_salary
from (
    select department_id, min(salary) as min_salary
    from employees
    group by department_id
) as department_lowest;


-- ==========================================
-- 6. SUBQUERY USING EXISTS
-- ==========================================

-- 35. Display employees if department 1 has employees
select * from employees e
where exists (
    select 1 from employees
    where department_id = 1
);

-- 36. Display employees who have other employees in the same department
select * from employees e
where exists (
    select 1 from employees e2
    where e.department_id = e2.department_id
    and e.id <> e2.id
);


-- ==========================================
-- 7. SUBQUERY USING NOT EXISTS
-- ==========================================

-- 37. Display employees who do not have another employee with the same salary
select * from employees e
where not exists (
    select 1 from employees e2
    where e.salary = e2.salary
    and e.id <> e2.id
);


-- ==========================================
-- END OF SUBQUERIES ASSIGNMENT
-- ==========================================
