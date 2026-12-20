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

## 3. Data Structures, Algorithms, and Design Decisions

### 3.1 Database and Data Organization

### 3.2 Python Data Structures

### 3.3 Directed and Weighted Graph

### 3.4 Algorithms and Design Decisions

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

My long-term goal is to develop an interactive transportation analysis platform integrating historical service data, geographic visualization, passenger demand, operational performance and route optimization.

Future development will depend on data availability, accessibility, quality and technical feasibility.

[View the Project Roadmap](ROADMAP.md)
