CREATE DATABASE CompanyDB
USE CompanyDB

CREATE TABLE Departments(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL,
    Location NVARCHAR(50)
)

CREATE TABLE Employees(
    Id INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(50) NOT NULL,
    Salary DECIMAL,
    DepartmentId INT,
    FOREIGN KEY(DepartmentId) REFERENCES Departments(Id) ON DELETE SET NULL
)

CREATE TABLE Projects(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Title NVARCHAR(50) NOT NULL,
    Budget DECIMAL,
    ManagerId INT,
    FOREIGN KEY(ManagerId) REFERENCES Employees(Id) ON DELETE SET NULL
)

CREATE TABLE EmployeeProjects(
    ProjectId INT,
    FOREIGN KEY(ProjectId) REFERENCES Projects(Id) ON DELETE CASCADE,
    EmployeeId INT,
    FOREIGN KEY(EmployeeId) REFERENCES Employees(Id) ON DELETE CASCADE,
    PRIMARY KEY(ProjectId, EmployeeId)
)

INSERT INTO Departments
VALUES ('IT', 'Sumqayit'),
('Marketing', 'Baki'),
('Tehlukesizlik', 'Berde'),
('Biznes', 'Qebele')

INSERT INTO Employees
VALUES ('Asif Hacizade', 1432, 1),
('Orxan Veliyev', 1432, 4),
('Vusal Kerimove', 1432, 2),
('Adil Bayramov', 1432, 3)

INSERT INTO Employees
VALUES ('Vusale', 1432, 1),
('Arif', 1432, 4),
('Aydan', 1432, 2),
('Qalib', 1432, 3)

INSERT INTO Projects
VALUES ('Proyekt1', 123123, 2),
('Proyekt2', 123123, 3),
('Proyekt3', 123123, 4),
('Proyekt4', 123123, 1)

INSERT INTO EmployeeProjects
VALUES (1,5),
(2,6),
(3,7),
(4,8)

DELETE FROM Departments WHERE Id = 1

SELECT * FROM Employees

DELETE FROM Employees WHERE Id = 1
DELETE FROM Employees WHERE Id = 5

SELECT * FROM EmployeeProjects

DELETE FROM Projects WHERE Id = 2

SELECT * FROM EmployeeProjects

SELECT E.FullName, P.Title FROM EmployeeProjects AS EP
JOIN Employees AS E ON E.Id = EP.EmployeeId
JOIN Projects AS P ON P.Id = EP.ProjectId

SELECT * FROM Projects AS P
JOIN Employees AS E ON P.ManagerId = E.Id

SELECT * FROM Projects

SELECT E.FullName FROM EmployeeProjects AS EP
LEFT JOIN Employees AS E ON E.Id = EP.EmployeeId WHERE EP.ProjectId IS NULL

SELECT * FROM Departments AS D
LEFT JOIN Employees AS E ON D.Id = E.DepartmentID WHERE DepartmentId IS NULL