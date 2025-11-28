-- Seed Data for Global Production Database

INSERT INTO Plants (PlantID, PlantName, Location, Region, CapacityPerDay) VALUES
(1, 'Plant Alpha', 'Chicago, USA', 'North America', 500),
(2, 'Plant Beta', 'Berlin, Germany', 'Europe', 450),
(3, 'Plant Gamma', 'Shanghai, China', 'Asia', 600),
(4, 'Plant Delta', 'Sao Paulo, Brazil', 'South America', 400);

INSERT INTO ProductionLines (LineID, PlantID, LineName) VALUES
(101, 1, 'Line A1'), (102, 1, 'Line A2'),
(201, 2, 'Line B1'), (202, 2, 'Line B2'),
(301, 3, 'Line C1'), (302, 3, 'Line C2'),
(401, 4, 'Line D1');

-- Sample Production Runs for a specific date
INSERT INTO ProductionRuns (RunID, LineID, Date, Shift, TargetOutput, ActualOutput, ScrapCount) VALUES
(1001, 101, '2023-10-25', 'Morning', 200, 195, 2),
(1002, 101, '2023-10-25', 'Evening', 200, 198, 1),
(1003, 201, '2023-10-25', 'Morning', 180, 170, 5),
(1004, 301, '2023-10-25', 'Morning', 250, 255, 0);

-- Sample Downtime Events
INSERT INTO DowntimeEvents (EventID, RunID, StartTime, EndTime, ReasonCode, Description) VALUES
(501, 1003, '2023-10-25 09:00:00', '2023-10-25 09:45:00', 'MECH_FAIL', 'Conveyor belt jam'),
(502, 1001, '2023-10-25 14:15:00', '2023-10-25 14:30:00', 'MAT_SHORT', 'Waiting for raw material');

-- Sample Defects
INSERT INTO Defects (DefectID, RunID, DefectType, Quantity) VALUES
(601, 1003, 'Scratch', 3),
(602, 1003, 'Dent', 2),
(603, 1001, 'Paint', 2);
