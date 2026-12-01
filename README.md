# Transportation Demand Analytics | SQL Server

**Author:** Emeka Richard Kalu

## Overview
An anonymized portfolio case study based on a collaborative transportation analytics project. The objective was to establish a reliable data foundation for seasonal passenger-demand monitoring.

## Personal contribution
My assigned responsibilities covered SQL automation and data integrity, and I shared responsibility for SQL Server integration and seasonal-naive forecasting. I do not claim sole authorship of the original team's code or other analytical workstreams.

## Methodology
- Standardize carrier identifiers and reporting dates.
- Check duplicate carrier-week keys, missing counts and reconciliation against source totals.
- Aggregate carrier counts into weekly terminal totals, then average reported weekly totals by month.
- Compare each month with the same month in the previous year using a calendar-based join.

## Business application
A transparent seasonal benchmark can support demand monitoring and flag sustained growth. Monthly averages of weekday departures are not monthly passenger totals. Staffing and bay allocation require finer-grained operational data.

## Reproduction
Run `demo.sql` in a SQL Server query window. This newly written demonstration uses entirely synthetic observations; it is not the original corporate pipeline. No original corporate records, names, metrics or team scripts are included. The SQL has not been executed in SQL Server in this environment.
