# NYC Subway Network Analysis

**Tatiana Jara · CIS 277 · Data Structures and Algorithms**

## 1. Project Overview and Chosen Pathway

**Pathway B — Original Project**

I chose the New York City subway to explore two questions. How does recorded train service vary by route, time and station? How much of a route’s estimated travel time comes from riding trains and how much comes from transfers?

The Python dashboard covers November 1–30, 2026. Its hourly and weekday views count 224,865 eligible trips, each assigned to its earliest recorded departure. The stop view counts 6,033,768 departures because a single trip can serve many stops. These figures describe train service. Measuring passenger demand requires separate ridership data.

The planned route search will use a fixed graph from the November 17 SQL pilot. Changing the dashboard dates leaves the graph weights unchanged.

## 2. Initial Plan and Success Criteria

**Routing plan documented December 20, 2026**

### 2.1 Problem Statement

A station can serve several routes and directions. Representing it as a single point can hide the cost of changing trains. The SQL graph preserves each stop and route combination as a separate vertex. Directed edges represent travel and transfers, with weights in seconds.

### 2.2 Intended Users

Transit analysts can filter the dashboard by date, weekday and hour to compare service patterns. The route planner will let them select an origin and destination, inspect the stops and transfers along the path, and check how the individual costs add up. The estimate will exclude any waiting time absent from the graph weights.

### 2.3 Project Development Timeline

I began working locally before creating this repository. The dates below summarize earlier discussions and saved work. The remaining implementation plan follows the timeline.

| Date in 2026 | Documented progress | Evidence or decision |
|---|---|---|
| October 2 | Explored a transportation analysis project. | Identified the need for a public dataset with trip and stop records. |
| October 17 | Reviewed trip IDs, stop IDs, arrivals and departures. | Considered how to organize trips and stops in a relational database. |
| November 18 | Selected NYC Subway and saved the first documented pair of historical CSV files. | Both files cover service on November 17. |
| December 10 | Analyzed trip duration in PostgreSQL. | The pilot export contains 8,662 rows. |
| December 12 | Examined intervals between station departures and prepared the graph representation. | SQL exports included station-level headways and graph vertices. |
| December 19 | Validated the November files and tested interactive tables. | The hourly and weekday tables produced the same monthly totals for all 30 routes. |
| December 20 | Investigated the blocked street map layer and reviewed the graph inputs. | Prepared an offline map using station coordinates and optional GTFS paths. Local verification is pending. The graph contains 2,021 vertices and 13,858 directed edges. |

### 2.4 Development Milestones

1. **Load the SQL graph into Python.** Validate vertex IDs, edge endpoints and nonnegative weights. Store outgoing edges in a dictionary of adjacency lists. Include vertices with no outgoing edges.
2. **Implement Dijkstra’s algorithm.** Use Python’s `heapq` for the minimum priority queue. Write the logic to update distances, skip outdated entries, track predecessors and reconstruct the path. Update a predecessor only when the new cost is strictly lower. The pilot includes 1,910 zero-cost transfer edges. Strict improvement prevents repeated updates around equal-cost cycles such as the two-way transfer at 72 St.
3. **Test and document the route search.** Run the sample cases and verify the pilot route. Record actual results and pass or fail outcomes. Explain time and space costs, compare the adjacency list with an adjacency matrix and prepare a reproducible walkthrough.

### 2.5 Success Criteria

These are expected outcomes for the planned implementation. All edge weights are in seconds.

| Test | Input | Expected outcome |
|---|---|---|
| Pilot route | `101S_1` to `104S_1` | From Van Cortlandt Park–242 St through 238 St to 231 St. Two 90-second edges total 180 seconds. |
| Lower-cost path | A → C costs 10, A → B costs 2, B → C costs 3 | A → B → C costs 5. |
| Same origin and destination | A → A for a valid vertex | Return A with a cost of 0. |
| Unknown destination | A valid origin and an unknown vertex | Identify the invalid destination. |
| Invalid weight | An edge with a weight of −1 | Reject the graph before searching. |
| Disconnected vertices | Two valid vertices with no connecting path | Report that the destination is unreachable. |
| Changed input | Reduce A → C from 10 to 4 in the lower-cost case | Choose A → C for 4 seconds. |
| Zero-cost cycle | A → B and B → A cost 0, B → C costs 5 | Finish with A → B → C for 5 seconds. |

## 3. Data Structures, Algorithms, and Design Decisions

## 4. My Contribution

## 5. Setup and Run Instructions

## 6. Tests and Results

## 7. Demonstration

## 8. Complexity, Tradeoffs, and Limitations

## 9. AI Use and Reflection

I used ChatGPT as a learning and development support tool throughout this project. It helped me develop and debug portions of the Python code, interpret data validation results, and improve the technical documentation.

For example, ChatGPT helped me understand how adjacency lists represent subway connections, how a priority queue supports Dijkstra’s algorithm, and how to investigate timestamp inconsistencies in historical transit data.

I selected the project topic, defined the analytical objectives, collected the datasets, executed the code, reviewed the results, and made decisions about the project's direction and future development.

## 10. Sources and Credits

### 10.1 Data Sources

- [Subway Data NYC](https://subwaydata.nyc/)  
  Historical NYC subway trip and stop-time records used for the November 2026 operational analysis.

- [Metropolitan Transportation Authority (MTA) – Developer Resources](https://www.mta.info/developers)  
  Static GTFS datasets containing routes, stations, schedules, transfers, geographic coordinates, and service calendars.

- [GTFS Schedule Reference](https://gtfs.org/documentation/schedule/reference/)  
  Technical reference for understanding transit data structures, field definitions, relationships, and scheduling conventions.

### 10.2 Programming Languages and Database Technologies

- [Python](https://www.python.org/) – Data processing, validation, analysis, and visualization.
- [PostgreSQL](https://www.postgresql.org/) – Relational database management, SQL analysis, and graph construction.

### 10.3 Python Libraries and Data Technologies

- [Pandas](https://pandas.pydata.org/) – Data manipulation, validation, aggregation, and pivot tables.
- [Matplotlib](https://matplotlib.org/) – Statistical charts and data visualization.
- [ipywidgets](https://ipywidgets.readthedocs.io/) – Interactive dashboard controls and filters.
- [Folium](https://python-visualization.github.io/folium/) – Initial interactive geographic visualization.
- [Apache Arrow and PyArrow](https://arrow.apache.org/docs/python/) – Data serialization and compression testing.
- [Apache Parquet](https://parquet.apache.org/) – Columnar storage and compression performance evaluation.

### 10.4 Data Structures and Algorithm References

- Dijkstra, E. W. (1959). A note on two problems in connexion with graphs. *Numerische Mathematik, 1*, 269–271.  
  https://doi.org/10.1007/BF01386390

- [Python heapq – Heap Queue Algorithm](https://docs.python.org/3/library/heapq.html)  
  Reference for the priority queue planned for the shortest-path implementation.

### 10.5 Geographic and Mapping Resources

- [OpenStreetMap Contributors](https://www.openstreetmap.org/copyright)
- [OpenStreetMap Tile Usage Policy](https://operations.osmfoundation.org/policies/tiles/)
  Street map imagery requested during the initial mapping experiments. Access restrictions led to the development of an offline alternative using GTFS coordinates and route shapes.

### 10.6 Development Environment

- [Visual Studio Code](https://code.visualstudio.com/)
- [Jupyter Notebook](https://jupyter.org/)
- [GitHub](https://github.com/)

### 10.7 AI-Assisted Development

- [OpenAI – ChatGPT](https://chatgpt.com/)  
  Details about AI assistance, personal contributions, and reflection are documented in Section 9.

### 10.8 Data Ownership and Attribution

All external datasets, libraries, and third-party resources remain subject to their respective licenses and terms of use.

This independent academic project was developed for educational and research purposes. It is not affiliated with or endorsed by the Metropolitan Transportation Authority.

## 11. Future Enhancements

The long-term goal of this project is to develop an interactive transportation analysis platform that integrates historical service data, geographic information, passenger demand, operational performance indicators, and route optimization algorithms.

The proposed enhancements are expected to be developed progressively, depending on the availability, accessibility, quality, and completeness of the required information.

Some of these objectives may require access to additional datasets, institutional information, real-time transportation feeds, historical passenger records, fare transactions, and other operational resources that may be subject to access restrictions, licensing agreements, privacy regulations, or technical limitations.

If sufficient and reliable information becomes available, the project will explore the feasibility of implementing the following enhancements. The scope and methodology ofeach analysis may be adjusted according to the available data and research findings.

The following enhancements are planned for future development.

### 11.1 Historical Data Expansion

The current historical analysis covers November 2026. Future development will expand the dataset to include at least one complete year of subway operations.

Planned improvements include:

- Monthly and annual service comparisons.
- Seasonal service pattern analysis.
- Weekday, weekend, and holiday comparisons.
- Identification of recurring operational disruptions.
- Analysis of long-term changes in service frequency.
- Evaluation of service reliability and operational variability.

A larger historical dataset will help determine whether the patterns identified during the initial analysis are recurring or isolated events.

### 11.2 Passenger Demand and Ridership Analysis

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

### 11.3 Fare and Revenue Analysis

Future research will explore the financial characteristics of subway operations using available fare and payment data.

Potential areas of analysis include:

- Fare categories and payment methods.
- Full-fare and reduced-fare transactions.
- Daily, monthly, and annual fare revenue.
- Revenue distribution by station and time period.
- Relationships between ridership and fare revenue.
- Analysis of fare changes and passenger behavior.

Revenue estimates will account for available information about transfers, discounts, fare caps, and payment rules.

### 11.4 Operational Performance and Service Reliability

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

### 11.5 Geographic Information Systems and Interactive Mapping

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

### 11.6 Advanced Route Planning and Optimization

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

### 11.7 Data Quality and Temporal Anomaly Investigation

Future research will continue investigating unresolved data quality and timestamp inconsistencies identified during the initial validation process.

The November 2026 analysis identified:

- Two ambiguous trip identifier groups affecting four trip records.
- Four trips without associated stop records.
- Five ambiguous daylight saving time records.
- Thirty-four residual extreme temporal differences.

These records will remain documented and available for future investigation.

A complete year of historical data will help evaluate whether these anomalies are associated with recurring service patterns, calendar transitions, data collection limitations, or other operational conditions.

Additional validation rules will be developed when sufficient evidence is available to support them.

### 11.8 Data Engineering and Storage Optimization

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

### 11.9 Real-Time Transportation Data Integration

Future versions will explore the integration of real-time transportation feeds using GTFS Realtime.

Potential features include:

- Real-time train position visualization.
- Updated arrival and departure predictions.
- Service alert monitoring.
- Identification of delays and service disruptions.
- Comparison of historical and real-time service patterns.
- Dynamic route recommendations.

This integration will support the development of a more responsive transportation monitoring system.

### 11.10 Predictive Analytics and Machine Learning

Once sufficient historical data becomes available, predictive models will be explored to support transportation planning and operational analysis.

Potential applications include:

- Passenger demand forecasting.
- Travel time prediction.
- Delay prediction.
- Detection of unusual operational patterns.
- Forecasting of station activity.
- Identification of potential service reliability issues.

Models will be evaluated using appropriate performance metrics, chronological training and testing datasets, and comparisons against simple baseline methods.

### 11.11 Public Web Application Development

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

### 11.12 Multimodal Transportation Integration

In the long term, the project may expand beyond the NYC subway system to include additional transportation networks.

Potential integrations include:

- MTA bus services.
- NJ TRANSIT bus and rail services.
- PATH train services.
- Commuter rail networks.
- Walking connections between transportation systems.

This expansion would support the development of a multimodal transportation network capable of analyzing complete passenger journeys across different public transit services.

### 11.13 Long-Term Research Objective

My long-term objective is to combine my background in transportation engineering with my education in computer science to develop data-driven solutions for public transportation systems.

Through the application of data structures, algorithms, database management, statistical analysis, geographic information systems, and predictive analytics, I aim to investigate opportunities to improve transportation efficiency, service reliability, accessibility, and passenger mobility.

This project represents the foundation for continued research and professional development in intelligent transportation systems (ITS).

### 11.14 Data Availability and Research Limitations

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

### 11.15 Potential Future Data Sources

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
