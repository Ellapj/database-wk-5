-- Database Indexing and Optimization Assignment
-- Author: Marymagdalene
-- Date: 22/09/2025

-- ==========================================
-- Question 1: Drop Index
-- ==========================================
-- Write an SQL query to drop an index named IdxPhone from customers table

DROP INDEX IdxPhone ON customers;

-- Alternative syntax (depending on MySQL version):
-- ALTER TABLE customers DROP INDEX IdxPhone;


-- ==========================================
-- Question 2: Create User
-- ==========================================
-- Write an SQL query to create a user named bob with password 'S$cu3r3!' 
-- restricted to localhost hostname

CREATE USER 'bob'@'localhost' IDENTIFIED BY 'S$cu3r3!';

-- Note: The user is automatically restricted to localhost as specified in the hostname part


-- ==========================================
-- Question 3: Grant Privileges
-- ==========================================
-- Write an SQL query to grant the INSERT privilege to user bob on salesDB database

GRANT INSERT ON salesDB.* TO 'bob'@'localhost';

-- Note: This grants INSERT privilege on all tables in the salesDB database
-- To grant on specific table, use: GRANT INSERT ON salesDB.table_name TO 'bob'@'localhost';


-- ==========================================
-- Question 4: Change Password
-- ==========================================
-- Write an SQL query to change the password for user bob to 'P$55!23'

ALTER USER 'bob'@'localhost' IDENTIFIED BY 'P$55!23';

-- Alternative syntax for older MySQL versions:
-- SET PASSWORD FOR 'bob'@'localhost' = PASSWORD('P$55!23');


-- ==========================================
-- Additional Notes and Best Practices
-- ==========================================
/*
1. Index Management:
   - Always verify an index exists before dropping it
   - Consider the impact on query performance before dropping indexes
   - Use SHOW INDEX FROM table_name; to view existing indexes

2. User Management:
   - Always use strong passwords with special characters, numbers, and mixed case
   - Restrict users to specific hostnames for better security
   - Follow the principle of least privilege when granting permissions

3. Security Considerations:
   - Regularly rotate passwords
   - Monitor user activities through logs
   - Revoke unnecessary privileges periodically
   - Use FLUSH PRIVILEGES; after making user/privilege changes (though modern MySQL auto-flushes)

4. Query Verification:
   - Test each query in a development environment first
   - Use SHOW GRANTS FOR 'bob'@'localhost'; to verify granted privileges
   - Use SELECT USER(); to verify current user context
*/
