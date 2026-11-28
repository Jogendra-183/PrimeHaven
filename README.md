# 🏡 PrimeHaven — Real Estate Network

<div align="center">

  <img src="docs/banner.png" alt="PrimeHaven Real Estate Network" width="100%" />

  <br/>

  ### A Modern Real Estate Marketplace Powered by Spring Boot Microservices

  A full-stack property management platform connecting clients, agents, and administrators through secure authentication, property discovery, visit scheduling, and inquiry management.

  <br/>

  <p>
    <img src="https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java 17"/>
    <img src="https://img.shields.io/badge/Spring_Boot-Backend-6DB33F?style=for-the-badge&logo=springboot&logoColor=white" alt="Spring Boot"/>
    <img src="https://img.shields.io/badge/Spring_Cloud-Microservices-6DB33F?style=for-the-badge&logo=spring&logoColor=white" alt="Spring Cloud"/>
    <img src="https://img.shields.io/badge/PostgreSQL-Database-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
  </p>

  <p>
    <img src="https://img.shields.io/badge/React-18-20232A?style=for-the-badge&logo=react&logoColor=61DAFB" alt="React"/>
    <img src="https://img.shields.io/badge/Vite-Frontend-646CFF?style=for-the-badge&logo=vite&logoColor=white" alt="Vite"/>
    <img src="https://img.shields.io/badge/Security-JWT-000000?style=for-the-badge&logo=jsonwebtokens&logoColor=white" alt="JWT"/>
    <img src="https://img.shields.io/badge/Architecture-REST_API-blue?style=for-the-badge" alt="REST API"/>
  </p>

  <br/>

  **[Features](#-key-features) • [Architecture](#-system-architecture) • [Tech Stack](#-technology-stack) • [API](#-api-reference) • [Installation](#-getting-started)**

</div>

---

## 📑 Table of Contents

1. [Project Overview](#-project-overview)
2. [Key Features](#-key-features)
3. [System Architecture](#-system-architecture)
4. [Technology Stack](#-technology-stack)
5. [API Reference](#-api-reference)
6. [Getting Started](#-getting-started)
7. [Test Accounts](#-test-accounts)
8. [Project Structure](#-project-structure)
9. [Application Screenshots](#-application-screenshots)
10. [Future Enhancements](#-future-enhancements)
11. [Author](#-author)

---

## 📖 Project Overview

**PrimeHaven Real Estate Network** is a full-stack real estate marketplace designed to simplify property discovery, property management, and client-agent interactions.

The platform provides dedicated role-based dashboards for three user categories:

- **Clients:** Explore properties, save favourites, schedule property visits, and communicate with agents.
- **Agents:** Manage property listings, handle visit requests, and respond to customer inquiries.
- **Administrators:** Monitor platform activities, manage users, and oversee marketplace operations.

The backend follows a **microservices architecture**, with independent Spring Boot services communicating through an API Gateway and registering with a Eureka Discovery Server.

Each business service maintains its own PostgreSQL database, while JWT-based authentication protects secured endpoints.

The frontend is developed using React and Vite, featuring a responsive interface with a modern sand-and-terracotta design system.

---

## ✨ Key Features

### 👤 Client Dashboard

- Browse and filter available properties.
- View property information and map locations.
- Save properties to a personal wishlist.
- Schedule property visits.
- Track and cancel visit requests.
- Send inquiries to property agents.
- View responses from agents.

### 🏠 Agent Dashboard

- Create, update, and delete property listings.
- Manage property availability and status.
- Confirm, complete, and cancel property visits.
- Respond to client inquiries.
- Monitor listing and visit performance.
- View dashboard analytics.

### 🛡️ Admin Dashboard

- Access platform-wide statistics.
- Monitor property listings and transactions.
- Manage platform activities.
- View user directories.
- Oversee visits and inquiries.
- Access administrative analytics.

### ⚙️ Platform Capabilities

| Feature | Description |
|---|---|
| Authentication | JWT-based authentication |
| Authorization | Role-based access control |
| Microservices | Independent Spring Boot services |
| Service Discovery | Netflix Eureka |
| API Routing | Spring Cloud Gateway |
| Database | Database-per-service architecture |
| Exception Handling | Centralized service-level exception handling |
| Testing | JUnit and Spring Boot Test |
| Frontend | Responsive React application |

**Supported roles:** `CLIENT` · `AGENT` · `ADMIN`

**Property statuses:** `AVAILABLE` · `UNDER_NEGOTIATION` · `RESERVED` · `SOLD`

---

## 🏗️ System Architecture

<div align="center">

  <img src="docs/architecture.png" alt="PrimeHaven Microservices Architecture" width="100%"/>

  <br/>

  <sub><b>Figure 1:</b> PrimeHaven Microservices System Architecture</sub>

</div>

### Microservices Overview

| Component | Port | Responsibility |
|---|:---:|---|
| Eureka Server | 8761 | Service registration and discovery |
| API Gateway | 6001 | Centralized routing and CORS |
| Auth Service | 6002 | User registration, login and JWT |
| Property Service | 6003 | Property listing management |
| Visit Service | 6004 | Property visit scheduling |
| Inquiry Service | 6005 | Client inquiries and agent responses |
| React Frontend | 5173 | User interface and dashboards |

### Service Communication

1. The frontend sends API requests to the API Gateway.
2. The Gateway routes requests to the appropriate microservice.
3. Eureka provides service registration and discovery.
4. Auth Service authenticates users and issues JWT tokens.
5. Protected services validate incoming authentication tokens.
6. Visit and Inquiry services communicate with Property Service to retrieve relevant property information.

---

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Programming Language | Java 17 |
| Backend Framework | Spring Boot |
| Microservices | Spring Cloud |
| API Gateway | Spring Cloud Gateway |
| Service Discovery | Netflix Eureka |
| ORM | Hibernate, Spring Data JPA |
| Security | JWT, Custom Authentication Filters |
| Database | PostgreSQL |
| Frontend | React 18, Vite |
| Routing | React Router |
| API Communication | Axios, REST APIs |
| Animation | Framer Motion, GSAP |
| Maps | Leaflet, React-Leaflet |
| Charts | Recharts |
| UI Components | Lucide Icons, React Hot Toast |
| Testing | JUnit, Spring Boot Test |
| Build Tool | Maven |

---

## 📡 API Reference

All frontend API requests are routed through the API Gateway.

**Base URL:** `http://localhost:6001`

### Authentication Service

| Method | Endpoint | Access | Description |
|:---:|---|---|---|
| POST | `/signup` | Public | Register a new user |
| POST | `/signin` | Public | Authenticate and generate JWT |

### Property Service

| Method | Endpoint | Access | Description |
|:---:|---|---|---|
| GET | `/properties` | Public | Retrieve all properties |
| GET | `/properties/{id}` | Public | Retrieve property details |
| POST | `/properties` | Agent, Admin | Create property listing |
| PUT | `/properties/{id}` | Agent, Admin | Update property |
| PUT | `/properties/{id}/status` | Agent, Admin | Update property status |
| DELETE | `/properties/{id}` | Agent, Admin | Delete property |

### Visit Service

| Method | Endpoint | Access | Description |
|:---:|---|---|---|
| POST | `/visits` | Client, Admin | Book a property visit |
| GET | `/visits` | Authenticated | Retrieve visits |
| PUT | `/visits/{id}/status` | Agent, Admin | Update visit status |
| DELETE | `/visits/{id}` | Client, Admin | Cancel a visit |

### Inquiry Service

| Method | Endpoint | Access | Description |
|:---:|---|---|---|
| POST | `/inquiries` | Client, Admin | Submit an inquiry |
| GET | `/inquiries` | Authenticated | Retrieve inquiries |
| PUT | `/inquiries/{id}` | Authenticated | Update or respond to inquiry |
| DELETE | `/inquiries/{id}` | Client, Admin | Withdraw an inquiry |

**Authentication Header**

Protected endpoints require a valid JWT token:

```http
Authorization: Bearer <your_jwt_token>
Content-Type: application/json
```

---

## 🚀 Getting Started

Follow these steps to run PrimeHaven locally.

### Prerequisites

Make sure the following software is installed:

- Java Development Kit 17+
- Maven
- Node.js 18+
- npm
- PostgreSQL

### 1. Clone the Repository

```bash
git clone https://github.com/Jogendra-183/PrimeHaven.git

cd PrimeHaven
```

### 2. Create PostgreSQL Databases

Open PostgreSQL or pgAdmin and execute:

```sql
CREATE DATABASE primehaven_auth_db;

CREATE DATABASE primehaven_property_db;

CREATE DATABASE primehaven_visit_db;

CREATE DATABASE primehaven_inquiry_db;
```

### 3. Configure Application Properties

Open the `application.properties` file inside each microservice.

Configure your PostgreSQL credentials:

```properties
spring.datasource.username=postgres
spring.datasource.password=YOUR_DB_PASSWORD
```

Configure the JWT secret consistently across all four services:

```properties
jwt.secret=YOUR_LONG_RANDOM_SECRET
```

Use the property names expected by your actual service configuration.

### 4. Start the Backend Services

Start each service in a separate terminal.

**Terminal 1 — Eureka Server**

```bash
cd project/EUREKA-SERVER
./mvnw spring-boot:run
```

**Terminal 2 — API Gateway**

```bash
cd project/API-GATWAY
./mvnw spring-boot:run
```

**Terminal 3 — Auth Service**

```bash
cd project/AUTH-SERVICE
./mvnw spring-boot:run
```

**Terminal 4 — Property Service**

```bash
cd project/PROPERTY-SERVICE
./mvnw spring-boot:run
```

**Terminal 5 — Visit Service**

```bash
cd project/VISIT-SERVICE
./mvnw spring-boot:run
```

**Terminal 6 — Inquiry Service**

```bash
cd project/INQUIRY-SERVICE
./mvnw spring-boot:run
```

> On Windows PowerShell, use `.\mvnw.cmd spring-boot:run` if the wrapper does not execute directly.

### 5. Verify Service Registration

Open:

[http://localhost:8761](http://localhost:8761)

Verify that the microservices are registered successfully with Eureka.

### 6. Start the Frontend

Open another terminal:

```bash
cd primehaven-frontend

npm install

npm run dev
```

Configure the frontend environment variable in `.env`:

```env
VITE_API_BASE_URL=http://localhost:6001
```

Open the application:

[http://localhost:5173](http://localhost:5173)

### 7. Run Backend Tests

```bash
cd project/PROPERTY-SERVICE

./mvnw test
```

Repeat for the other services where tests are available.

---

## 🔑 Test Accounts

The following are sample local-development accounts, provided they have been seeded in your database.

| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Agent | `agent_sarah` | `agent123` |
| Client | `client_alex` | `client123` |

> **Security Notice:** These credentials are intended only for local development. Never use sample credentials in production.

---

## 📂 Project Structure

```text
PrimeHaven/
│
├── primehaven-frontend/
│   └── src/
│       ├── components/
│       ├── pages/
│       │   ├── public/
│       │   ├── auth/
│       │   ├── client/
│       │   ├── agent/
│       │   ├── admin/
│       │   └── properties/
│       ├── services/
│       ├── styles/
│       └── utils/
│
├── project/
│   ├── EUREKA-SERVER/
│   ├── API-GATWAY/
│   ├── AUTH-SERVICE/
│   ├── PROPERTY-SERVICE/
│   ├── VISIT-SERVICE/
│   └── INQUIRY-SERVICE/
│
├── docs/
│   ├── banner.png
│   ├── architecture.png
│   └── screenshots/
│       ├── home.png
│       ├── listings.png
│       ├── client.png
│       ├── agent.png
│       ├── admin.png
│       └── analytics.png
│
├── start-all.ps1
├── stop-all.ps1
└── README.md
```

---

## 📸 Application Screenshots

Explore the PrimeHaven application interface and its role-based dashboards.

### 1. Home Page

<div align="center">
  <img src="docs/screenshots/home.png" alt="PrimeHaven Home Page" width="100%"/>
  <br/>
  <sub><b>Figure 2:</b> PrimeHaven Home Page</sub>
</div>

### 2. Property Listings

<div align="center">
  <img src="docs/screenshots/listings.png" alt="Property Listings Page" width="100%"/>
  <br/>
  <sub><b>Figure 3:</b> Property Discovery and Listings</sub>
</div>

### 3. Role-Based Dashboards

<table>
  <tr>
    <td align="center" width="50%">
      <img src="docs/screenshots/client.png" alt="Client Dashboard" width="100%"/>
      <br/>
      <b>Client Dashboard</b>
    </td>
    <td align="center" width="50%">
      <img src="docs/screenshots/agent.png" alt="Agent Dashboard" width="100%"/>
      <br/>
      <b>Agent Dashboard</b>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="2">
      <img src="docs/screenshots/admin.png" alt="Admin Dashboard" width="85%"/>
      <br/>
      <b>Admin Dashboard</b>
    </td>
  </tr>
</table>

### 4. Analytics Dashboard

<div align="center">
  <img src="docs/screenshots/analytics.png" alt="PrimeHaven Analytics Dashboard" width="100%"/>
  <br/>
  <sub><b>Figure 7:</b> Platform Analytics and Performance Insights</sub>
</div>

---

## 🗺️ Future Enhancements

- [ ] Docker Compose deployment for simplified service startup.
- [ ] Dedicated admin user-management APIs.
- [ ] Property image upload and media management.
- [ ] Email notifications for visit confirmations.
- [ ] Cloud deployment and production configuration.
- [ ] Advanced property recommendation system.

---

## 👨‍💻 Author

<div align="center">

  ### Jogendra Sai

  B.Tech — Computer Science and Engineering  
  KL University

  <br/>

  <a href="https://www.linkedin.com/in/jogendra-sai-7bb879355/">
    <img src="https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn"/>
  </a>

  <a href="https://github.com/Jogendra-183">
    <img src="https://img.shields.io/badge/GitHub-Follow-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
  </a>

  <a href="mailto:jogendrasai780@gmail.com">
    <img src="https://img.shields.io/badge/Email-Contact-D14836?style=for-the-badge&logo=gmail&logoColor=white" alt="Email"/>
  </a>

</div>

---

<div align="center">

  **Built with ❤️ using Java, Spring Boot, React and PostgreSQL**

  ⭐ If you find PrimeHaven useful, consider giving this repository a star!

</div>
