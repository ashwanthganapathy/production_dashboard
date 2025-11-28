-- Schema for Global Production Database

CREATE TABLE Plants (
    PlantID INT PRIMARY KEY,
    PlantName VARCHAR(100),
    Location VARCHAR(100),
    Region VARCHAR(50),
    CapacityPerDay INT
);

CREATE TABLE ProductionLines (
    LineID INT PRIMARY KEY,
    PlantID INT,
    LineName VARCHAR(50),
    FOREIGN KEY (PlantID) REFERENCES Plants(PlantID)
);

CREATE TABLE ProductionRuns (
    RunID INT PRIMARY KEY,
    LineID INT,
    Date DATE,
    Shift VARCHAR(20),
    TargetOutput INT,
    ActualOutput INT,
    ScrapCount INT,
    FOREIGN KEY (LineID) REFERENCES ProductionLines(LineID)
);

CREATE TABLE DowntimeEvents (
    EventID INT PRIMARY KEY,
    RunID INT,
    StartTime DATETIME,
    EndTime DATETIME,
    ReasonCode VARCHAR(50),
    Description TEXT,
    FOREIGN KEY (RunID) REFERENCES ProductionRuns(RunID)
);

CREATE TABLE Defects (
    DefectID INT PRIMARY KEY,
    RunID INT,
    DefectType VARCHAR(50),
    Quantity INT,
    FOREIGN KEY (RunID) REFERENCES ProductionRuns(RunID)
);
