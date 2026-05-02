# Sports Trial Management Database
This project is a PostgreSQL database design practice project. It models a sports trial management system, including athletes, officials, trial events, medical support, equipment use, sponsorship payments, travel stipend registration, chairs, and trackers.
The purpose of this project is to practice relational database design, SQL table creation, constraints, sample data insertion, and basic query writing.
## Features
- Design relational database tables
- Define primary keys and foreign keys
- Use `CHECK` constraints for data validation
- Use `ON DELETE CASCADE` to maintain referential integrity
- Insert sample records into multiple tables
- Run SQL queries to retrieve useful information
- Practice PostgreSQL database implementation
- Model relationships between athletes, officials, trials, trackers, chairs, equipment, and payments
## Database Entities
The database includes tables related to:
- Athletes
- Trial events
- Officials
- Medical packages
- Equipment
- Sponsorship payments
- Travel stipend registration
- Trackers
- Chairs
- Other supporting entities used in the sports trial management system
## Technologies Used
- PostgreSQL
- SQL
## How to Run
1. Open PostgreSQL, pgAdmin, or another SQL editor.
2. Create a new database.
3. Open the SQL file:
```text
sports_trial_management.sql
```
4. Run the script from top to bottom.
5. Check that all tables are created successfully.
6. Run the sample queries at the bottom of the file.
## Example SQL Concepts Used
This project demonstrates the following SQL concepts:
```sql
CREATE TABLE
DROP TABLE
PRIMARY KEY
FOREIGN KEY
CHECK
INSERT INTO
SELECT
ON DELETE CASCADE
```
## Project Structure
```text
sports-trial-database/
│
├── sports_trial_management.sql
└── README.md
```
## Learning Outcomes
Through this project, I practiced how to:
- Convert a real-world scenario into relational database tables
- Identify relationships between different entities
- Apply primary key and foreign key constraints
- Use SQL constraints to improve data integrity
- Insert and manage sample data
- Write basic SQL queries for data retrieval
- Understand how relational tables connect with each other
- Build a simple database system using PostgreSQL
## Notes
This project was created for database learning and academic practice. The data used in this project is sample data and does not represent real individuals or organizations.
