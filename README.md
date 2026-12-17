# Assignment-1-SQL---DDL-Commands-Constraints
In this assignment, I created the database and tables to explore SQL DDL commands and data integrity constraints in MySQL.

## What I Did
1. Created the `Employee` database.
2. Created the `Departments` table with `department_id` and `department_name`.
3. Created the `Location` table with `location_id` and `location`.
4. Created the `Employees` table with `employee_id`, `employee_name`, `gender`, `age`, `hire_date`, `designation`, `department_id`, `location_id`, and `salary`.
5. Added a new `EMAIL` column to `Employees` using `ALTER TABLE ... ADD COLUMN`.
6. Modified `designation` in `Employees` to `VARCHAR(200)` using `ALTER TABLE ... MODIFY`.
7. Dropped the `age` column from `Employees` using `ALTER TABLE ... DROP COLUMN`.
8. Renamed `hire_date` to `date_of_joining` using `ALTER TABLE ... RENAME COLUMN`.
9. Renamed `Departments` to `Departments_Info` and `Location` to `Locations` using `RENAME TABLE`.
10. Truncated `Employees` using `TRUNCATE TABLE`.
11. Dropped the `Employees` table and then dropped the `Employee` database using `DROP`.

## Recreating the Database with Constraints
1. Recreated the `Employee` database.
2. Recreated the `Departments` table with `PRIMARY KEY`, `UNIQUE`, and `NOT NULL` constraints on `department_id`, along with `UNIQUE` and `NOT NULL` constraints on `department_name`.
3. Recreated the `Location` table with `AUTO_INCREMENT`, `PRIMARY KEY`, and `UNIQUE` constraints on `location_id`, and `NOT NULL` and `UNIQUE` constraints on `location`.
4. Recreated the `Employees` table with a `UNIQUE` constraint on `employee_id`, a `NOT NULL` constraint on `employee_name`, `ENUM('M', 'F')` on `gender`, a `CHECK (age >= 18)` constraint on `age`, and a `DEFAULT (CURRENT_DATE())` constraint on `hire_date`. It also includes `designation` and `salary` without extra constraints, as well as `FOREIGN KEY` constraints on `department_id` and `location_id` that reference `department_id` in the `Departments` table and `location_id` in the `Location` table.
