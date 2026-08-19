# FurEver Home - Pet Adoption Management System

A Java EE web application for managing pet adoption, adopter accounts, adoption requests, appointments, pet records and vaccination records.

## Overview

The **Pet Adoption Management System** is built using a Java EE architecture with:

- Java 8
- Java EE 8 / Servlet 4.0
- JSP
- Servlets
- EJB Session Beans
- JPA 2.2 / EclipseLink
- MySQL
- JDBC
- GlassFish 5
- Apache NetBeans

The application is packaged as an Enterprise Application (EAR) containing:

- `PetAdoptionSystem-war.war` — web layer containing JSP pages and Servlets
- `PetAdoptionSystem-ejb.jar` — EJB business layer and JPA entities

## Features

### Adopter

- Register an account
- Log in and log out
- Browse available pets
- View detailed pet information
- View vaccination information
- Submit adoption requests
- View adoption requests
- Cancel adoption requests
- View appointments

### Administrator

- Log in as an administrator
- View the administrator dashboard
- Manage pet records
- Create, update and delete pets
- Manage adoption requests
- Approve, reject or cancel requests
- Manage appointments
- Create, update and delete appointments
- Manage vaccination records
- Create, update and delete vaccination records

## Project Structure

```text
PetAdoptionSystem/
├── PetAdoptionSystem-ejb/
│   ├── src/
│   │   ├── conf/
│   │   │   └── META-INF/
│   │   │       ├── persistence.xml
│   │   │       └── glassfish-resources.xml
│   │   └── java/
│   │       ├── ejb/
│   │       │   ├── AdoptionServiceBean.java
│   │       │   ├── AppointmentServiceBean.java
│   │       │   ├── PetServiceBean.java
│   │       │   ├── UserServiceBean.java
│   │       │   └── VaccinationServiceBean.java
│   │       └── entity/
│   │           ├── Admin.java
│   │           ├── Adopter.java
│   │           ├── AdoptionRequests.java
│   │           ├── Appointments.java
│   │           ├── Pets.java
│   │           ├── Users.java
│   │           └── Vaccinations.java
│   └── nbproject/
│
├── PetAdoptionSystem-war/
│   ├── src/java/servlet/
│   │   ├── LoginServlet.java
│   │   ├── RegisterServlet.java
│   │   ├── LogoutServlet.java
│   │   ├── HomeServlet.java
│   │   ├── AdoptionServlet.java
│   │   ├── AdoptionRequestServlet.java
│   │   ├── CancelRequestServlet.java
│   │   ├── AppointmentServlet.java
│   │   ├── MyAppointmentsServlet.java
│   │   ├── PetDetailsServlet.java
│   │   ├── PetManagementServlet.java
│   │   ├── VaccinationServlet.java
│   │   ├── ViewAdoptionRequestsServlet.java
│   │   └── AdminDashboardServlet.java
│   │
│   ├── web/
│   │   ├── register.jsp
│   │   ├── login.jsp
│   │   ├── navbar.jsp
│   │   ├── admin/
│   │   └── adopter/
│   │
│   └── nbproject/
│
├── build.xml
└── README.md
```

## Architecture

The project uses a three-layer Java EE architecture:

```text
┌──────────────────────────────┐
│        Web Browser           │
│       JSP / HTML / CSS       │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│       Web Layer              │
│          Servlets            │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│      Business Layer          │
│       EJB Session Beans      │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│      Persistence Layer       │
│       JPA / Entities         │
└──────────────┬───────────────┘
               │
               │ JDBC / JTA
               ▼
┌──────────────────────────────┐
│        MySQL Database        │
└──────────────────────────────┘
```

## Database

The application uses MySQL with the database name:

```text
petadoption
```

The configured MySQL connection uses:

```text
Host: localhost
Port: 3306
Database: petadoption
```

The main entities include:

- `Users`
- `Pets`
- `AdoptionRequests`
- `Appointments`
- `Vaccinations`

The JPA persistence unit is:

```text
PetAdoptionSystem-ejbPU
```

and uses the JTA datasource:

```text
jdbc/petadoption
```

## Requirements

Install the following before running the project:

1. **JDK 8**
2. **Apache NetBeans**
3. **GlassFish 5**
4. **MySQL Server**
5. MySQL JDBC driver

The project is configured for Java source/target level 1.8 and GlassFish 5.

## Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/umyuua/fureverhome
cd PetAdoptionSystem
```

### 2. Create the MySQL database

Open MySQL and create the database:

```sql
CREATE DATABASE petadoption;
```

If a database/schema SQL file is provided with the project, import it into `petadoption`.

### 3. Configure MySQL

The GlassFish resource configuration is located at:

```text
PetAdoptionSystem-ejb/src/conf/META-INF/glassfish-resources.xml
```

The default development configuration expects:

```text
Host: localhost
Port: 3306
Database: petadoption
Username: root
```


### 4. Configure GlassFish

Add GlassFish 5 as the application server in NetBeans.

The project uses a GlassFish JDBC connection pool and JNDI datasource named:

```text
jdbc/petadoption
```

The persistence configuration is located at:

```text
PetAdoptionSystem-ejb/src/conf/persistence.xml
```

### 5. Open the project in NetBeans

Open the `PetAdoptionSystem` project in Apache NetBeans.

Make sure:

- GlassFish 5 is selected as the application server.
- MySQL Server is running.
- The `petadoption` database exists.
- The JDBC datasource is correctly configured.

### 6. Build and Run

In NetBeans:

```text
Clean and Build Project
```

Then:

```text
Run Project
```

The configured web context root is:

```text
/fureverhome
```

The registration page is configured as the application's welcome page.

## Authentication

The application supports two user types:

- **Admin**
- **Adopter**

After login, the application checks the user's entity type and redirects accordingly:

```text
Admin   → /admin/dashboard
Adopter → /home
```

## Security Disclaimer

> [!WARNING]
> **This project is for educational/demo purposes and is NOT production-ready.**
>
> Any account created through the **Sign Up / Register** functionality stores the password as **plain text without hashing**. The current implementation directly saves the password supplied during registration and later compares the supplied password directly against the database value.
>
> **Do not use a real password or a password that you use on another website/service when testing this project.**
>
> For a production application, passwords should never be stored in plain text. Use a dedicated password-hashing algorithm such as **Argon2id, bcrypt, or scrypt**, together with appropriate authentication and security controls.


## Known Limitations

- User passwords are stored without hashing.
- The default database configuration contains local development credentials.
- The application should not be deployed to a production environment without additional security hardening.
- Production authentication, authorization, secret management, validation, logging and other security controls may require further implementation.

## Adoption Workflow

```text
Register
   ↓
Login
   ↓
Browse Pets
   ↓
View Pet Details
   ↓
Submit Adoption Request
   ↓
Administrator Reviews Request
   ↓
Approve / Reject / Cancel
   ↓
Schedule Appointment
   ↓
Appointment
   ↓
Adoption Process Completed
```

## Main Components

### EJB Services

The business layer contains:

- `UserServiceBean`
- `PetServiceBean`
- `AdoptionServiceBean`
- `AppointmentServiceBean`
- `VaccinationServiceBean`

### Servlets

The web layer contains Servlets responsible for:

- Authentication
- Registration
- Logout
- Pet browsing
- Pet management
- Adoption requests
- Appointment management
- Vaccination management
- Administrator dashboard

### JPA Entities

The persistence layer contains entities representing:

- Users
- Admins
- Adopters
- Pets
- Adoption requests
- Appointments
- Vaccinations

## Development Notes

This project was developed as an academic Java EE application demonstrating:

- Enterprise Java development
- Servlet-based web applications
- EJB business components
- JPA persistence
- MySQL database integration
- GlassFish deployment
- Role-based application flows
- CRUD operations
- Adoption workflow management

