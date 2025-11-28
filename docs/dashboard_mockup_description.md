# Dashboard Mockup Description

This document describes the layout and visualizations for the Power BI Production Dashboard.

## Page 1: Global Overview
**Purpose**: High-level view for executives to monitor global operations.

- **Map Visual**: World map showing plant locations. Bubble size represents `ActualOutput`. Color indicates status (Green: On Target, Red: Below Target).
- **KPI Cards**:
  - Total Global Output (Sum of `ActualOutput`)
  - Global Efficiency % (`ActualOutput` / `TargetOutput`)
  - Total Downtime Hours
- **Bar Chart**: Production by Region.

## Page 2: Plant Performance Detail
**Purpose**: Detailed analysis for Plant Managers.

- **Slicer**: Select Plant (Alpha, Beta, Gamma, Delta).
- **Line Chart**: Hourly production vs Target for the selected day.
- **Gauge Chart**: Current Shift Efficiency.
- **Table**: Production Lines status (Running, Stopped, Maintenance).

## Page 3: Quality & Downtime
**Purpose**: Root cause analysis for Quality Engineers.

- **Pareto Chart**: Top 5 Downtime Reasons (by Duration).
- **Donut Chart**: Defect distribution by Type (Scratch, Dent, Paint, etc.).
- **Scatter Plot**: Correlation between Machine Speed and Defect Rate.
