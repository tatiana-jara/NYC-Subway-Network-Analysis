# NYC Subway Network Analysis — Future Enhancements

The long-term goal of this project is to develop an interactive transportation analysis platform that integrates historical service data, geographic information, passenger demand, operational performance indicators, and route optimization algorithms.

The proposed enhancements are expected to be developed progressively, depending on the availability, accessibility, quality, and completeness of the required information.

Some of these objectives may require access to additional datasets, institutional information, real-time transportation feeds, historical passenger records, fare transactions, and other operational resources that may be subject to access restrictions, licensing agreements, privacy regulations, or technical limitations.

If sufficient and reliable information becomes available, the project will explore the feasibility of implementing the following enhancements. The scope and methodology of each analysis may be adjusted according to the available data and research findings.

The following enhancements are planned for future development.

## 1. Historical Data Expansion

The current historical analysis covers November 2026. Future development will expand the dataset to include at least one complete year of subway operations.

Planned improvements include:

- Monthly and annual service comparisons.
- Seasonal service pattern analysis.
- Weekday, weekend, and holiday comparisons.
- Identification of recurring operational disruptions.
- Analysis of long-term changes in service frequency.
- Evaluation of service reliability and operational variability.

A larger historical dataset will help determine whether the patterns identified during the initial analysis are recurring or isolated events.

## 2. Passenger Demand and Ridership Analysis

Future versions will incorporate passenger ridership data to evaluate the relationship between transportation supply and demand.

The analysis will explore:

- Passenger entries by station, date, and hour.
- Peak and off-peak passenger demand.
- Weekday and weekend ridership patterns.
- Stations with high passenger activity.
- Relationships between passenger demand and service frequency.
- Identification of potential service supply and demand imbalances.

Where sufficient data is available, future research will also investigate origin-destination patterns, passenger transfers, and estimated train occupancy.

Passenger information will be analyzed using aggregated and anonymized data.

## 3. Fare and Revenue Analysis

Future research will explore the financial characteristics of subway operations using available fare and payment data.

Potential areas of analysis include:

- Fare categories and payment methods.
- Full-fare and reduced-fare transactions.
- Daily, monthly, and annual fare revenue.
- Revenue distribution by station and time period.
- Relationships between ridership and fare revenue.
- Analysis of fare changes and passenger behavior.

Revenue estimates will account for available information about transfers, discounts, fare caps, and payment rules.

## 4. Operational Performance and Service Reliability

Additional operational indicators will be developed to evaluate the quality and consistency of subway service.

Planned key performance indicators (KPIs) include:

- Average and median headway.
- Headway variability.
- Service regularity.
- Estimated passenger waiting time.
- Travel time variability.
- Scheduled versus recorded service.
- Service completion rates.
- Frequency and duration of operational disruptions.

These indicators will support the identification of routes, stations, and time periods that may require operational improvements.

## 5. Geographic Information Systems and Interactive Mapping

The geographic visualization component will be expanded to provide a more detailed representation of the subway network and its surrounding urban environment.

Planned enhancements include:

- Integration of street-level geographic maps.
- Visualization of streets, avenues, and intersections.
- Integration of borough and neighborhood boundaries.
- Color-coded subway routes.
- Interactive station information.
- Visualization of transfer stations.
- Geographic representation of shortest paths.
- Passenger demand heatmaps.
- Visualization of service coverage and accessibility.

Future development will evaluate geographic data providers, locally hosted map tiles, and offline mapping alternatives to improve reliability and reproducibility.

## 6. Advanced Route Planning and Optimization

The route planning component will be expanded to support different passenger preferences and transportation optimization objectives.

Future routing options will include:

- Minimum estimated travel time.
- Minimum number of transfers.
- Minimum walking distance.
- Accessibility-aware routing.
- Alternative route recommendations.
- Route recalculation during service disruptions.
- Time-dependent route planning.

Additional algorithms will be evaluated, including:

- Breadth-First Search (BFS) for minimum-edge paths.
- A* Search for geographic route optimization.
- Multi-criteria shortest-path algorithms.
- Time-dependent shortest-path algorithms.

Algorithm performance will be evaluated using execution time, memory consumption, solution quality, and the number of explored vertices.

## 7. Data Quality and Temporal Anomaly Investigation

Future research will continue investigating unresolved data quality and timestamp inconsistencies identified during the initial validation process.

The November 2026 analysis identified:

- Two ambiguous trip identifier groups affecting four trip records.
- Four trips without associated stop records.
- Five ambiguous daylight saving time records.
- Thirty-four residual extreme temporal differences.

These records will remain documented and available for future investigation.

A complete year of historical data will help evaluate whether these anomalies are associated with recurring service patterns, calendar transitions, data collection limitations, or other operational conditions.

Additional validation rules will be developed when sufficient evidence is available to support them.

## 8. Data Engineering and Storage Optimization

As the historical dataset grows, the project will require more efficient data storage and processing strategies.

Planned improvements include:

- Implementation of Apache Parquet storage.
- Evaluation of ZSTD compression at a larger scale.
- Data partitioning by year, month, and dataset type.
- Incremental data loading.
- Automated data validation.
- Processing and error logs.
- Database indexing and query optimization.
- Automated generation of validation reports.

The initial Parquet benchmark demonstrated the potential for reducing storage requirements. Future testing will evaluate performance across larger datasets and different processing workloads.

## 9. Real-Time Transportation Data Integration

Future versions will explore the integration of real-time transportation feeds using GTFS Realtime.

Potential features include:

- Real-time train position visualization.
- Updated arrival and departure predictions.
- Service alert monitoring.
- Identification of delays and service disruptions.
- Comparison of historical and real-time service patterns.
- Dynamic route recommendations.

This integration will support the development of a more responsive transportation monitoring system.

## 10. Predictive Analytics and Machine Learning

Once sufficient historical data becomes available, predictive models will be explored to support transportation planning and operational analysis.

Potential applications include:

- Passenger demand forecasting.
- Travel time prediction.
- Delay prediction.
- Detection of unusual operational patterns.
- Forecasting of station activity.
- Identification of potential service reliability issues.

Models will be evaluated using appropriate performance metrics, chronological training and testing datasets, and comparisons against simple baseline methods.

## 11. Public Web Application Development

One of the main long-term objectives is to transform this project into a publicly accessible web application.

The website will integrate the different components developed throughout the project into a centralized interactive platform.

Planned features include:

- Interactive operational dashboards.
- Dynamic pivot tables and visualizations.
- Date, route, station, and time filters.
- Geographic subway network maps.
- Origin and destination selection.
- Route planning and optimization.
- Historical service performance comparisons.
- Passenger demand visualization.
- Downloadable analytical reports.
- Responsive design for desktop and mobile devices.

The platform will be designed to support transportation analysts, researchers, students, and public transit users.

## 12. Multimodal Transportation Integration

In the long term, the project may expand beyond the NYC subway system to include additional transportation networks.

Potential integrations include:

- MTA bus services.
- NJ TRANSIT bus and rail services.
- PATH train services.
- Commuter rail networks.
- Walking connections between transportation systems.

This expansion would support the development of a multimodal transportation network capable of analyzing complete passenger journeys across different public transit services.

## 13. Long-Term Research Objective

My long-term objective is to combine my background in transportation engineering with my education in computer science to develop data-driven solutions for public transportation systems.

Through the application of data structures, algorithms, database management, statistical analysis, geographic information systems, and predictive analytics, I aim to investigate opportunities to improve transportation efficiency, service reliability, accessibility, and passenger mobility.

This project represents the foundation for continued research and professional development in intelligent transportation systems (ITS).

## 14. Data Availability and Research Limitations

The successful implementation of the proposed future enhancements will depend on access to sufficient, reliable, and representative data.

Potential limitations include:

- Restricted access to transportation agency databases.
- Limited availability of historical passenger demand data.
- Incomplete fare and revenue information.
- Differences in data formats across transportation agencies.
- Historical data inconsistencies and missing records.
- Geographic data licensing and usage restrictions.
- Privacy and confidentiality requirements.
- Computational and infrastructure requirements.

Whenever possible, publicly available and authorized datasets will be prioritized.

If the required information is unavailable, the scope of the research will be adapted accordingly. Any assumptions, estimates, data limitations, and methodological decisions will be documented to maintain transparency, reproducibility, and analytical integrity.

## 15. Potential Future Data Sources

The following organizations and data platforms may be considered for future research, subject to data availability, access permissions, licensing requirements, and research feasibility.

- MTA Open Data
- New York State Open Data
- NYC Open Data
- NJ TRANSIT Developer Resources
- Port Authority of New York and New Jersey
- GTFS Realtime Feeds
- Publicly available passenger ridership datasets
- Publicly available fare and revenue datasets

These potential sources have not yet been integrated into the current implementation.
