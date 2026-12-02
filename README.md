# CampusWorkshop Hub

A full-stack app where students search and register for campus workshops, and admins add, update and delete workshops.

**Stack:** React (Vite) + Spring Boot microservices + Spring Data JPA + MySQL

| Part | Port |
|---|---|
| Frontend (React) | 5173 |
| Auth Service | 8081 |
| Workshop Service | 8082 |
| Registration Service | 8083 |

## Prerequisites

- JDK 17
- Maven 3.9+
- Node.js 18+ and npm
- MySQL 8 running on `localhost:3306`

## How to run

### 1. Database

The services create their databases and tables automatically, so no setup is needed if your MySQL login is `root` / `root`.

If your MySQL username or password is different, set these environment variables in each terminal before starting a service:

```bash
# Mac / Linux
export DB_USERNAME=your_username
export DB_PASSWORD=your_password

# Windows PowerShell
$env:DB_USERNAME="your_username"
$env:DB_PASSWORD="your_password"
```

(Optional) To create the tables manually, run `database/schema.sql` in MySQL first.

### 2. Start the backend (three terminals)

```bash
cd auth-service
mvn spring-boot:run
```

```bash
cd workshop-service
mvn spring-boot:run
```

```bash
cd registration-service
mvn spring-boot:run
```

Wait until each one prints `Started ...Application`. The first run takes a few minutes while Maven downloads dependencies.

### 3. Start the frontend (fourth terminal)

```bash
cd frontend
npm install
npm run dev
```

Open **http://localhost:5173** in your browser.

### 4. Log in

| Role | Login |
|---|---|
| Admin | `admin@campus.com` / `admin123` (created automatically on first start) |
| Student | Click **Register** on the login page and create an account |

Five sample workshops are added automatically the first time the Workshop Service starts.

## Run the tests

No database is needed for the tests.

```bash
cd auth-service && mvn test
cd ../workshop-service && mvn test
cd ../registration-service && mvn test
```

Expected: `BUILD SUCCESS` in each service (8, 12 and 10 tests).

## Troubleshooting

| Problem | Fix |
|---|---|
| "Cannot reach the server" in the browser | One of the three backend services is not running |
| `Access denied for user 'root'` | Set `DB_USERNAME` and `DB_PASSWORD` as shown above |
| Port already in use | Close the program using the port, or change `server.port` in that service's `src/main/resources/application.properties` |
| Registration says the Workshop Service is not reachable | Start the Workshop Service (port 8082) first |
| `mvn` or `npm` not recognized | Install Maven or Node.js, then reopen the terminal |
