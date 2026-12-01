# Inventory Management System

A complete inventory management project built using Java, SQLite, and a vanilla JavaScript frontend.

## Features

- User authentication with SQLite-backed login
- Product management with add, edit, delete, and search
- Order creation with cart and validation
- Automatic stock deduction on order confirmation
- Dashboard statistics from SQLite
- Billing screen with printable invoice
- Responsive dashboard and management interface

## Run the application

1. Open a terminal in this project folder.
2. Configure the required SendGrid email variables before starting the application:
   - `SENDGRID_API_KEY`
   - `SENDGRID_FROM_EMAIL` (a sender address verified in SendGrid)

   Order confirmations are sent to the email address entered on the order form. SendGrid must have sender authentication configured or it will reject delivery.
3. Run:
   ```bash
   mvn clean package
   java -jar target/inventory-management-system-1.0.0.jar
   ```
4. Open `http://localhost:8080` in the browser.
5. Login with:
   - Username: `admin`
   - Password: `admin123`

## Project structure

- `src/main/java` – Java backend code
- `frontend` – HTML, CSS, and JavaScript files
- `database` – SQLite database file generated at runtime

## Notes

- The SQLite database is created automatically if it does not exist.
- Inventory changes are stored in SQLite and persisted across application restarts.
