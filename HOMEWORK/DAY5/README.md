# TMS Database Assignment – Day 5

This package contains the code and documentation based on the Tasks 1–6 in the supplied `HOMEWORK5.docx`. The SQL and MongoDB scripts retain the table names, collection names, sample values, operations and validation rules used in that document.

## Files

- `schema.sql` – Task 1 SQL Server database and table creation scripts.
- `seed_data.sql` – Task 1 sample records, SELECT/WHERE, UPDATE, DELETE, JOIN and invalid foreign-key test.
- `collections.js` – Task 3 collection creation and Task 4 JSON Schema validation collection.
- `seed_data.js` – Task 3 MongoDB sample documents and CRUD/filter operations.
- `validation_test.js` – Task 4 valid and deliberately invalid validation test commands, separated so the failed test can be run and screenshotted.
- `ERD.png` – Task 2 normalized ER diagram reproduced from the relationships and entities described in the homework.
- `README.md` – Execution notes and summaries of Tasks 5 and 6.

## Task 1 – SQL Server Database Design

The SQL Server database is `TMS_DB`. It contains these seven tables:

1. Learner
2. Course
3. Trainer
4. Batch
5. Enrollment
6. Attendance
7. Assessment_Score

The schema uses primary keys, foreign keys, UNIQUE, NOT NULL, CHECK and DEFAULT constraints as shown in the supplied homework.

### SQL Server execution

1. Open SQL Server Management Studio (SSMS).
2. Open `schema.sql` and execute it.
3. Open `seed_data.sql` and execute the sample inserts and queries.
4. The invalid foreign-key insertion near the end of `seed_data.sql` is expected to fail. Run it separately if you want to capture the error without interrupting the other statements.
5. Capture screenshots of table creation, inserted rows, SELECT queries, JOIN results and the expected constraint error.

**Note:** `schema.sql` uses `CREATE DATABASE TMS_DB;`. If that database already exists, SQL Server will report that the database already exists. Use a fresh database or skip the CREATE DATABASE statement and select the existing database.

## Task 2 – Database Normalization

The homework explains UNF, 1NF, 2NF and 3NF. Its final normalized entities are:

- Trainer: `Trainer_ID` (PK), `Trainer_Name`
- Course: `Course_ID` (PK), `Course_Name`, `Trainer_ID` (FK)
- Learner: `Learner_ID` (PK), `Learner_Name`, `Course_ID` (FK)
- Attendance: (`Learner_ID`, `Attendance_Date`) composite PK; `Learner_ID` (FK)

See `ERD.png` for the normalized ER diagram from Task 2. This is the Task 2 normalization model; Task 1's SQL Server implementation is the separate seven-table design listed above.

## Task 3 – MongoDB Database and Collections

The MongoDB database is `TMS_DB`. The three collections are:

- `course_content`
- `learner_feedback`
- `activity_log`

The `seed_data.js` file contains the sample documents and the required `insertOne`, `insertMany`, `find`, `findOne`, `$gt`, `$lt`, `$eq`, `updateOne`, `updateMany`, `deleteOne` and `deleteMany` operations.

### MongoDB execution

1. Open MongoDB Shell (`mongosh`).
2. Run `collections.js`.
3. Run `seed_data.js`.
4. Run `db` and `show collections` to verify the selected database and collections.
5. Capture screenshots of collections, documents and CRUD results.

If the collections already exist, the `db.createCollection()` commands may report `NamespaceExists`. In that case, do not recreate them; use the existing collections.

## Task 4 – MongoDB Schema Validation

`collections.js` creates `validated_feedback` with JSON Schema validation:

- `learner_id` must be an integer.
- `rating` must be an integer from 1 through 5.
- `feedback` must be a string.
- All three fields are required.

Run `validation_test.js` in `mongosh`. The valid document should be inserted. The document with rating `8` should be rejected because it exceeds the maximum permitted rating of `5`. Capture the validation error and the `find()` result.

The validation test uses `NumberInt()` so the values are explicitly stored as BSON integers, matching `bsonType: "int"`.

## Task 5 – SQL vs NoSQL Concepts

The homework's conceptual answers cover:

- SQL stores data in tables and commonly uses a fixed schema; NoSQL supports document, key-value and other models with flexible structures.
- ACID: Atomicity, Consistency, Isolation and Durability.
- BASE: Basically Available, Soft State and Eventual Consistency.
- Relational databases store rows and columns; document databases store JSON-like BSON documents.
- SQL Server is assigned to Enrollment and Attendance because structured relationships, constraints and transactions are important.
- MongoDB is assigned to Course Content and Learner Feedback because their document structures can be flexible.
- Polyglot Persistence means using multiple database types in one application.
- SQL Server system databases: `master`, `model`, `msdb`, `tempdb`.
- MongoDB system databases discussed: `admin`, `local`, `config`.
- `DELETE` removes rows, `TRUNCATE` removes all rows while retaining the table, and `DROP` removes the table structure and its data.

## Task 6 – SQL Data Types and Constraints

The homework demonstrates these SQL Server data types:

- `INT` – whole numbers.
- `VARCHAR` – variable-length text.
- `DATE` – date values.
- `DECIMAL` – fixed-precision decimal values.
- `BIT` – 0 or 1.
- `DATETIME` – date and time.

It also demonstrates these constraints:

- `PRIMARY KEY` – uniquely identifies each row.
- `FOREIGN KEY` – references a key in another table.
- `UNIQUE` – prevents duplicate values.
- `NOT NULL` – requires a value.
- `CHECK` – enforces a condition.
- `DEFAULT` – supplies a value when one is not specified.

## Screenshots to attach

Save your own screenshots in the `Screenshots` folders:

- SQL Server: database/table creation, data insertion, SELECT and JOIN output, failed foreign-key test.
- MongoDB: database and collections, sample documents, CRUD operations.
- Validation tests: successful valid insert, rejected rating-8 insert, and collection `find()` output.

The screenshot folders are placeholders; actual screenshots must be captured from your own SSMS and mongosh sessions.
