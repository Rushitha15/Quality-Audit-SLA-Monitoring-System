# Quality-Audit-SLA-Monitoring-System
SQL-based system for audit tracking, quality analysis, and SLA monitoring.
# 📊 Quality Audit and SLA Monitoring System

## 🚀 Overview

A SQL-based system designed to track audit records, identify quality exceptions, monitor SLA compliance, and generate performance reports. This project simulates real-world quality assurance and operational monitoring processes commonly used in customer support, content review, and quality operations teams.

## 🗄️ Database

**Database Name:** `QualityAuditDB`

### 📋 Tables

#### 📝 audit_records

Stores audit information including:

* 👤 Agent details
* 📂 Audit type
* ⭐ Quality scores
* 🚨 Escalation status
* 📅 Audit dates

#### ⏱️ sla_records

Stores SLA-related information including:

* 🆔 Case ID
* ⏳ Resolution time
* 🎯 SLA limit
* ✅ SLA compliance status

## ✨ Features

* 📌 Track and manage audit records
* 🔍 Identify low-quality audit scores
* 🚨 Detect escalated cases
* ⏱️ Monitor SLA compliance and violations
* 📈 Generate management reports
* 👥 Calculate agent-level quality metrics
* 📊 Analyze audit trends and performance

## 🛠️ SQL Concepts Used

### 🏗️ DDL

* CREATE DATABASE
* CREATE TABLE
* AUTO_INCREMENT
* GENERATED COLUMNS

### ✍️ DML

* INSERT INTO

### 📊 Querying & Analysis

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING

### 🔗 Joins

* INNER JOIN

### 📉 Aggregate Functions

* COUNT()
* AVG()
* MIN()
* MAX()
* SUM()

### ⚡ Conditional Logic

* CASE WHEN

### 🎓 Advanced SQL

* Subqueries
* KPI Reporting

## 🔄 Project Workflow

| Step | Description                                        |
| ---- | -------------------------------------------------- |
| 1️⃣  | Create Database and Tables                         |
| 2️⃣  | Insert Sample Audit and SLA Records                |
| 3️⃣  | Identify Low Quality Scores                        |
| 4️⃣  | Calculate Average Quality Score per Agent          |
| 5️⃣  | Count Audits by Type                               |
| 6️⃣  | Retrieve Escalated Cases                           |
| 7️⃣  | Detect SLA Violations                              |
| 8️⃣  | Generate Management Reports using JOINs            |
| 9️⃣  | Produce Agent-Level KPI Summaries using Subqueries |

## 💻 Tools & Technologies

* 🐬 MySQL 8.0+
* 🛠️ MySQL Workbench
* 📊 DBeaver
* ⌨️ MySQL Command Line Interface (CLI)

## ▶️ How to Run

1. 📂 Open MySQL Workbench or any MySQL-compatible client.
2. 📥 Import or open the `quality_audit_sla_system.sql` file.
3. ▶️ Execute the script.
4. 🔍 Run the queries section-by-section or execute the entire script.
5. 📈 Review the generated reports and insights.

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

* 🗄️ Database Design
* 📝 SQL Query Writing
* 📊 Data Analysis & Reporting
* 🔍 Quality Auditing Concepts
* ⏱️ SLA Monitoring
* 📈 KPI Generation
* 🧩 Business-Oriented Problem Solving

## 🌟 Key Skills Demonstrated

`SQL` • `Data Analysis` • `Quality Assurance` • `Reporting` • `SLA Monitoring` • `Auditing` • `Problem Solving` • `Business Analytics`

## 👩‍💻 Author

**Rushitha**

