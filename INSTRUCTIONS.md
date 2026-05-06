# 🏏 CrickMetrics - Setup Instructions

Welcome to the overhauled **CrickMetrics**! This project has been upgraded with a modern dark-themed UI, vibrant accents, and a robust Role-Based Access Control (RBAC) system.

## 🚀 Quick Start Guide

Follow these steps to get the project running on your local machine using VS Code.

### 1. Prerequisites
- **Python 3.8+** installed.
- **PostgreSQL** installed and running.
- **VS Code** installed.

### 2. Database Setup
1. Open your PostgreSQL terminal (psql) or a tool like pgAdmin.
2. Create a new database named `crickmetrics`:
   ```sql
   CREATE DATABASE crickmetrics;
   ```
3. Run the provided setup script to create tables and seed data:
   ```bash
   psql -d crickmetrics -f database/setup_database.sql
   ```
   *(Alternatively, copy the content of `database/setup_database.sql` and run it in your SQL editor)*

### 3. Backend Configuration
1. Navigate to the `backend` folder.
2. Create a file named `.env` (you can copy `.env.example`).
3. Update the database credentials in `.env`:
   ```env
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=crickmetrics
   DB_USER=your_postgres_username
   DB_PASSWORD=your_postgres_password
   SECRET_KEY=your_random_secret_key
   ```

### 4. Install Dependencies
Open your terminal in the `backend` folder and run:
```bash
pip install -r requirements.txt
```

### 5. Run the Application
Start the Flask server:
```bash
python app.py
```
The application will be available at: **`http://127.0.0.1:5000`**

---

## 🔐 Role-Based Access Control (RBAC)

The system features two distinct roles. Use these pre-seeded accounts to test:

| Role | Username | Password | Permissions |
|------|----------|----------|-------------|
| **Admin** | `admin` | `admin123` | Full access: View all data, Add/Delete players, Manage system. |
| **User** | `user` | `user123` | View-only access: Browse players, teams, matches, and standings. |

---

## 🎨 UI Enhancements
- **Modern Dark Theme**: Sleek `#0f172a` background for reduced eye strain.
- **Vibrant Accents**: High-contrast blue, indigo, and pink accents for a premium feel.
- **Responsive Design**: Works seamlessly on desktops and tablets.
- **Glassmorphism**: Subtle blur effects on navigation and cards.

## 📁 Project Structure
- `backend/`: Flask application, templates (HTML), and static assets (CSS).
- `database/`: SQL setup and seed scripts.
- `INSTRUCTIONS.md`: This guide.

---
*Enjoy managing your cricket league with CrickMetrics!*
