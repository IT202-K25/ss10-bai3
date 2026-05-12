CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100)
);

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Patients VALUES (1, 'Nguyễn Văn A'), (2, 'Trần Thị B'), (3, 'Lê Văn C');
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT d.Dept_Name AS 'Ten_Khoa',COUNT(DISTINCT p.Patient_ID) AS 'Tong_So_Benh_Nhan',SUM(i.Amount) AS 'Tong_Doanh_Thu'
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
JOIN Patients p ON i.Patient_ID = p.Patient_ID
GROUP BY d.Dept_ID, d.Dept_Name;
    
SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Tong_Doanh_Thu = 900.00
WHERE Ten_Khoa = 'Nội';