# roomsync-ballerina
Smart Roommate Organizer project using Ballerina

# RoomSync Backend

This is the backend service for **RoomSync**, a room management and roommate coordination application built using **Ballerina** and **MySQL**.

---

## Table of Contents

- [Features](#features)  
- [Prerequisites](#prerequisites)  
- [Setup](#setup)  
- [Configuration](#configuration)  
- [Running the Application](#running-the-application)  
- [API Endpoints](#api-endpoints)  
- [Testing](#testing)  
- [Contributing](#contributing)  
- [License](#license)  

---

## Features

- User registration and authentication  
- Room creation and management  
- Roommate assignment  
- Email notifications for room codes (optional)  
- RESTful API endpoints for frontend integration  

---

## Prerequisites

Make sure you have the following installed:

- [Ballerina](https://ballerina.io/downloads/) (Swan Lake or latest version)  
- [MySQL](https://dev.mysql.com/downloads/mysql/)  
- [Postman](https://www.postman.com/) (for API testing)  
- Git (optional, for cloning the repo)

---

## Setup

1. **Clone the repository** (if using Git):

   ```bash
   git clone https://github.com/yourusername/roomsync-backend.git
   cd roomsync-backend

## Install Ballerina dependencies:
bal build

## Setup MySQL database:
CREATE DATABASE roomsync;

## Import schema
mysql -u root -p roomsync < schema.sql

## Update the Ballerina.toml or config.bal file with your MySQL credentials:

[database]
url = "jdbc:mysql://localhost:3306/roomsync"
username = "root"
password = "yourpassword"

Email notifications (optional): Update email configurations in emailConfig.bal if sending room codes via email.

## Run the backend using Ballerina:

bal run

## The backend will start and listen on the default port (usually 9090). You can test endpoints using Postman:

Base URL: http://localhost:9090

Example: POST /user to register a new user.

## API Endpoints

### Users
POST /user – Create a new user

GET /user?email={email} – Get user by email

POST /login – User login

### Rooms
POST /room – Create a new room

GET /room/{roomCode} – Get room details

### Roommates
POST /roommates – Add roommates to a room

### Tasks & Chores
- `POST /tasks` – Create a new chore task (supports title, description, category, priority, roomCode, frequency, day)
- `GET /tasks?roomCode={code}` – List chores for a room
- `GET /tasks/{id}` – Get chore details
- `PUT /tasks/{id}` – Update chore
- `DELETE /tasks/{id}` – Delete chore

### Chore Rotation Routine & Scheduling Engine
- `POST /rooms/{roomCode}/rotate` – Run dynamic rotation routine for a room (decides which member does which task on when over the next 14 days)
- `POST /rooms/{roomCode}/auto-assign` – Auto-assign pending chores using preference & load matching
- `GET /rooms/{roomCode}/schedule-summary` – Workload distribution statistics (pending, completed, neglected per roommate)
- `POST /routine/run` – Trigger automated background routine across all rooms (marks overdue as neglected, replenishes upcoming schedules)

### Assignments
- `GET /assignments?roomCode={code}` – Get all assignments
- `GET /assignments/room/{roomCode}` – Get assignments for a specific room
- `GET /assignments/user/{userId}` – Get assignments for a specific roommate
- `PATCH /assignments/{id}/status` – Update chore assignment status (`Completed`, `Pending`, `Neglected`)
- `DELETE /assignments/{id}` – Delete assignment

### RotaTasks (Rule-based Rotations)
- `POST /rota` – Create a rota rule and generate schedule
- `GET /rotas` – List all rota rules
- `GET /rotas/{id}/current` – View current assignee for a rota

### Expenses
- `POST /expense` – Add a new expense
- `GET /expenses` – Get all expenses
- `DELETE /expense/{id}` – Delete expense

## Testing

Open Postman

Import the provided RoomSync.postman_collection.json (if available)

Test endpoints like registration, login, and room creation

## Contributing

Fork the repository

Create a new branch: git checkout -b feature-name

Make changes and commit: git commit -m "Description"

Push to branch: git push origin feature-name

Open a Pull Request
