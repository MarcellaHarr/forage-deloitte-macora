# Forage: Deloitte Australia Data Analytics Job Simulation

## Project overview

This repository recreates and extends my work on the Deloitte Australia Data Analytics job simulation on Forage, using R, Quarto and Positron instead of Tableau and spreadsheets. In the simulation, Deloitte's client, Macora Industries, needs help with two tasks:

1. **Task 1:** finding out where and why machines on their assembly lines are breaking down, using a month of telemetry data from four factories.
2. **Task 2:** *(coming soon)*

Each task has its own Quarto script in `scripts/`, which loads the data, checks it, and answers the client's questions step by step.

```
forage-deloitte-macora/
├── citation/        # bibliography and citation style
├── data/            # Forage data (not included, see Data)
├── images/public/   # images used in this README
├── output/          # charts and tables
├── scripts/
│   ├── 01_telemetry.qmd   # Task 1 analysis
│   └── utils.R            # helper functions and plot theme
├── styles/          # theme adjustments for rendered HTML
└── renv.lock        # package versions
```

## Data

The data for this project comes from the Forage job simulation and is **not included** in this repository, in line with Forage's Terms of Use. To get it, complete the simulation on [Forage](https://www.theforage.com).

Task 1: telemetry data (`daikibo-telemetry-data.json`)

- 160,704 messages from 36 machines: 9 machine types in each of 4 factories (Seiko, Shenzhen, Meiyo and Berlin).
- Each message records the machine, its location, a timestamp, its status (`healthy` or `unhealthy`) and a temperature reading.
- According to the brief, each machine sends a message every 10 minutes during May 2021.

## Task 1: Telemetry downtime analysis

**Script:** `scripts/01_telemetry.qmd`

Macora asked two questions:
1. In which location did machines break the most?
2. What are the machines that broke most often in that location?

And one business problem: *What is the biggest cause of interruptions on the assembly line?*

#### Approach
1. Loaded the JSON file and flattened its nested fields into 10 columns.
2. Cleaned the column names and converted the timestamps from milliseconds to dates and times.
3. Checked the data against the brief: 36 machines, 4 factories, 9 machine types and 4,464 messages per machine, with no missing values.
4. Following the same rule I used in Tableau, counted each unhealthy message as 10 minutes of potential downtime.
5. Totalled the downtime by factory (Question 1), then by machine type within the top factory (Question 2).
6. Went beyond the two questions by comparing every machine in all four factories, measuring the laser machines' share of downtime, and checking whether temperature was linked to downtime.

#### Results
- **Question 1:** Seiko had the most downtime, with 480 minutes (8 hours) from 48 unhealthy messages, just ahead of Shenzhen at 420 minutes. Meiyo had 110 minutes and Berlin 20.
- **Question 2:** All of Seiko's downtime came from one machine type, the LaserWelder. Seiko's other 8 machines reported no unhealthy messages.
- **Business problem:** laser equipment. The LaserWelder and LaserCutter caused 910 of the 1,030 downtime minutes (88.3%), across Seiko, Shenzhen and Meiyo. The problem isn't limited to one factory: it's tied to one kind of machine.
- **Temperature:** machines with downtime averaged about 25 °C whether healthy or unhealthy, so temperature doesn't explain the failures.

#### Recommendation

Macora should start by inspecting and servicing its laser machines, beginning with Seiko's LaserWelder and Shenzhen's LaserCutter, which together account for 84% of all downtime. I'd also ask Daikibo's tech team to fix the repeated timestamps, confirm what the temperature sensor measures, and record a reason with each unhealthy status.

## Task 2

*(coming soon)*

## Limitations
- **Timestamps:** each machine's timestamps cover only one day, repeated 31 times, so the data can't show when breakdowns happened. I measured downtime by counting messages, and I treat the data as May 2021 because that's how the brief describes it.
- **Temperature:** the brief doesn't state the unit. I assumed °C, since all four factories are in countries that use Celsius. Every machine, even the Furnace, averaged about 25 °C, so the sensor likely measures the surroundings rather than the machine itself.
- **Failure reasons:** the telemetry only records whether a machine was healthy, not why it failed, so this analysis can show which machines fail but not why.
- **Downtime estimate:** 10 minutes per unhealthy message is an estimate of potential downtime, not measured time offline.

## Conclusion
*(coming after Task 2)*

## Tools

- **Language and environment:** R 4.6.2, Positron, Quarto 1.7.33
- **Package management:** renv 1.3.1
- **R packages:** jsonlite, readxl, dplyr, tidyr, lubridate, ggplot2, forcats, scales, gt, gtExtras, svglite, here, sessioninfo

## How to reproduce
1. Clone this repository and open the folder in Positron or RStudio.
2. Restore the package versions:
    ```
    renv::restore()
    ```
3. Complete the simulation on Forage, then place `daikibo-telemetry-data.json` and `task_5_equality_table.xlsx` in the `data/` folder. (`load_raw_data()` in `utils.R` reads both files.)
4. Render the Task 1 script:
    ```
    quarto render scripts/01_telemetry.qmd
    ```


