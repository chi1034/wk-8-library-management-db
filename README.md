📚 Library Management Database System (Week 8 Final Project)

📖 Project Overview
This project is the **Week 8 Final Assignment** for the **Database Design & Management** module at **PLP Academy**.  
It implements a **Library Management System** using **MySQL**, designed to handle core library operations such as managing **Books, Authors, Members, and Loans**.  

The project demonstrates:
- Proper **database normalization** (up to **3NF**).  
- Implementation of **primary keys** and **foreign keys**.  
- Use of **constraints** like `NOT NULL`, `UNIQUE`, and referential integrity.  
- Realistic **sample data structure** and queries for reporting.  



🛠️ Features
1. **Authors** – Store author details.  
2. **Books** – Track books with ISBN, title, and publication year, linked to their authors.  
3. **Members** – Manage library members and their contact details.  
4. **Loans** – Record borrowed books, due dates, and return information.  


📌 Assignment Details

**Objective:**  
Design and implement a full-featured relational database using MySQL.

**Requirements:**
- Choose a real-world use case (e.g., Library Management, Student Records, Clinic Booking System, Inventory Tracking, E-commerce Store, etc.).  
- Create a relational database schema that includes:  
  - Well-structured tables.  
  - Proper constraints (**PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE**).  
  - Relationships (**One-to-One, One-to-Many, Many-to-Many**, where applicable).  
- Use SQL to implement the design.  

**Deliverables:**
- A single `.sql` file containing:  
  - `CREATE DATABASE` statement  
  - `CREATE TABLE` statements  
  - Relationship constraints  



🗄️ Database Schema

### Tables:
- **Authors** – Stores author details.  
- **Books** – Stores book details and references authors.  
- **Members** – Stores registered library members.  
- **Loans** – Tracks borrowing activities (relationships between members and books).  

### Relationships:
- **One-to-Many:**  
  - An author can write multiple books.  
  - A member can borrow multiple books.  
- **Many-to-One:**  
  - Each book belongs to one author.  
  - Each loan links a member to a specific book.  




👩‍💻 Author

Odii Chinenye Gift
PLP Academy – Database Design & Management (Week 8 Final Submission)