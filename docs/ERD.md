# Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    Plants ||--|{ ProductionLines : contains
    ProductionLines ||--|{ ProductionRuns : executes
    ProductionRuns ||--|{ DowntimeEvents : has
    ProductionRuns ||--|{ Defects : generates

    Plants {
        int PlantID PK
        string PlantName
        string Location
        string Region
        int CapacityPerDay
    }

    ProductionLines {
        int LineID PK
        int PlantID FK
        string LineName
    }

    ProductionRuns {
        int RunID PK
        int LineID FK
        date Date
        string Shift
        int TargetOutput
        int ActualOutput
        int ScrapCount
    }

    DowntimeEvents {
        int EventID PK
        int RunID FK
        datetime StartTime
        datetime EndTime
        string ReasonCode
        string Description
    }

    Defects {
        int DefectID PK
        int RunID FK
        string DefectType
        int Quantity
    }
```
