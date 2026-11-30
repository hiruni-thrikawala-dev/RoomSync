-- RoomSync Database Schema
CREATE DATABASE IF NOT EXISTS roomsync;
USE roomsync;

-- 1. Users Table
CREATE TABLE IF NOT EXISTS Users (
    id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    contact_number VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 2. Rooms Table
CREATE TABLE IF NOT EXISTS Rooms (
    id VARCHAR(36) PRIMARY KEY,
    room_code VARCHAR(10) NOT NULL UNIQUE,
    owner_id VARCHAR(36) NOT NULL,
    name VARCHAR(100) NOT NULL,
    roommate_ids JSON, 
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES Users(id) ON DELETE CASCADE
);

-- 3. Roommates Table
CREATE TABLE IF NOT EXISTS Roommates (
    user_id VARCHAR(36) PRIMARY KEY,
    room_code VARCHAR(10) NOT NULL,
    busyDays JSON, -- Array of integers representing busy days (0=Sunday, 1=Monday, etc.)
    dislikedChores JSON, -- Array of strings representing disliked chores
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(id) ON DELETE CASCADE
);

-- 4. Tasks Table
CREATE TABLE IF NOT EXISTS Tasks (
    id VARCHAR(36) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    room_code VARCHAR(10) DEFAULT '',
    priority VARCHAR(20) DEFAULT 'medium',
    frequency VARCHAR(20) DEFAULT 'weekly',
    day INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 5. RotaTasks Table (Recurring chore rotation rules)
CREATE TABLE IF NOT EXISTS RotaTasks (
    id VARCHAR(36) PRIMARY KEY,
    task_id VARCHAR(36) NOT NULL,
    room_code VARCHAR(10) DEFAULT '',
    roommateIds JSON NOT NULL, 
    startDate DATE NOT NULL,
    frequency ENUM('daily', 'weekly', 'biweekly', 'monthly') NOT NULL,
    day INT NOT NULL, -- For weekly: 0-6 (Sunday-Saturday), for monthly: 1-31
    history TEXT, -- Array of Assignment objects JSON
    currentIndex INT DEFAULT 0,
    currentAssignee VARCHAR(36),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES Tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (currentAssignee) REFERENCES Users(id) ON DELETE SET NULL
);

-- 6. Assignments Table (Actual task assignments with dates)
CREATE TABLE IF NOT EXISTS Assignments (
    id VARCHAR(36) PRIMARY KEY,
    task_id VARCHAR(36) NOT NULL,
    room_code VARCHAR(10) DEFAULT '',
    assignedDate DATE NOT NULL,
    assignee_id VARCHAR(36) NOT NULL,
    status ENUM('Pending', 'Completed', 'Neglected') DEFAULT 'Pending',
    completedDate TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (assignee_id) REFERENCES Users(id) ON DELETE CASCADE,
    FOREIGN KEY (task_id) REFERENCES Tasks(id) ON DELETE CASCADE
);

-- 7. Expenses Table
CREATE TABLE IF NOT EXISTS Expenses (
    id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    addedDate DATE NOT NULL,
    payer VARCHAR(36) NOT NULL,
    amount DECIMAL(10,2) DEFAULT 0.00,
    participants JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (payer) REFERENCES Users(id) ON DELETE CASCADE
);

-- Indexes for performance
CREATE INDEX idx_roommates_roomcode ON Roommates(room_code);
CREATE INDEX idx_assignments_assignee ON Assignments(assignee_id);
CREATE INDEX idx_assignments_date ON Assignments(assignedDate);
CREATE INDEX idx_assignments_status ON Assignments(status);
CREATE INDEX idx_rotatasks_frequency ON RotaTasks(frequency);
CREATE INDEX idx_expenses_paidby ON Expenses(payer);
CREATE INDEX idx_expenses_date ON Expenses(addedDate);
