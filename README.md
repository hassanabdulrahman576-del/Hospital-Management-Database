# Hospital Management System - Database Design

## 🏥 Project Overview
This repository contains a full database schema for a General Hospital system. It was designed to manage Wards, Patients, Consultants, Nurses, and Medication logs.

## 📊 Database Schema (ERD)
![Hospital ERD](HospitalERD.png)

## 📁 Project Structure
1. **Schema01.sql**: Contains the DDL (Data Definition Language) to create tables and relationships.
2. **SeedData02.sql**: Contains sample data to populate the database.
3. **Queries03.sql**: Practical SQL queries (Joins, Aggregations) to test the system.

## 🚀 Key Features
- **Ternary Relationship**: Tracks precisely which Nurse gave which Drug to which Patient.
- **Multi-valued Attribute**: Handled "Brand Names" for drugs using a separate table.
- **Relational Integrity**: Fully implemented Foreign Keys and Primary Keys.

---
**Designed by: [Hassan Abdelrahman]**
*Faculty of Computers and Information - Ain Shams University (Class of 2024)*