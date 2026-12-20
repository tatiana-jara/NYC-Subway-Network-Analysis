# NYC Subway Network Analysis

**Tatiana Jara · CIS 277 · Data Structures and Algorithms · Pathway B — Original Project**

[Open the interactive dashboard](https://tatiana-jara.github.io/NYC-Subway-Network-Analysis/) · [Follow the walkthrough](docs/DEMO.md) · [Inspect the graph](GRAPH_CHECKS.md)

## 1. Project Overview and Chosen Pathway

When did the most subway trips start in November 2026? The busiest hour across the month was **8:00–8:59 a.m. New York time**, with **13,333 trips** assigned to that hour by their earliest recorded departure.

I built a dashboard for transit analysts to compare recorded service by route, date, hour and stop. I also used the November 17 schedule to investigate how travel and transfers connect the network.

| Question | Data | Result |
|---|---|---|
| How many eligible trips were recorded? | November 1–30 | 224,865 trips across 30 routes |
| How often did trains depart from stops? | November 1–30 | 6,033,768 recorded departures |
| How connected was the scheduled network? | November 17 pilot | 2,021 vertices, 13,858 directed edges and 3 weakly connected components |

One trip can generate many stop departures. Neither measure counts passengers. Dashboard filters affect the historical analysis only. The scheduled graph stays fixed.

## 2. Initial Plan and Success Criteria

I began working locally before creating this repository. The timeline summarizes saved work. I documented the next routing phase on December 20, 2026, after building the dashboard and SQL graph.

| Date in 2026 | Milestone |
|---|---|
| October 2 and 17 | Explored public transportation data and identified relationships between trips and stops. |
| November 18 | Selected NYC Subway and saved historical records for November 17. |
| December 10–18 | Analyzed travel times and departure intervals in PostgreSQL, then built and checked a directed graph. |
| December 19–20 | Validated the monthly totals, tested the dashboard and opened the coordinate map locally after street tile requests failed. |

**Working prototype.** An analyst should be able to switch between hourly and weekday views without changing the trip total, reconcile mapped and unmapped departures, and check that every graph edge has valid endpoints and a nonnegative weight. Section 6 records the checks.

**Planned route search.** I plan to load the exported graph into Python, implement Dijkstra’s algorithm and reconstruct the path from predecessor links. The following are expected outcomes for future tests.

<details>
<summary>Routing acceptance criteria — implementation pending</summary>

| Input | Expected result |
|---|---|
| `101S_1` to `104S_1` | Travel through 238 St to 231 St in 180 seconds using two 90-second edges. |
| A → C costs 10, A → B costs 2, B → C costs 3 | Choose A → B → C for 5 seconds. |
| Reduce the direct cost to 4 | Choose A → C for 4 seconds. |
| Same valid origin and destination | Return that vertex with cost 0. |
| Unknown destination | Identify the invalid vertex. |
| Negative edge weight | Reject the graph before searching. |
| Disconnected vertices | Report that no path exists. |
| A ↔ B costs 0 and B → C costs 5 | Finish with A → B → C for 5 seconds. |

</details>

## 3. Data Structures, Algorithms, and Design Decisions

### 3.1 Relational database design

I applied concepts from my Database for Applications course in Oracle to [nine PostgreSQL tables](SQL/01_Database_Schema.sql). Two store historical records and seven store scheduled GTFS data. Keeping them separate lets me investigate missing matches. For example, 28 historical trips used route ID `SS`, which was absent from the static route table.

### 3.2 Python and dashboard data structures

In [notebook 02G](Notebooks/02G_Subway_Full_Dashboard.ipynb), pandas groups departure times by trip ID. I exclude ambiguous trip IDs within each daily trip file and use the earliest recorded departure for each eligible trip. The stop view counts records with a departure time and stop ID independently of that join.

The notebook exports grouped counts to HTML. In [index.html](index.html), the JavaScript function `draw()` scans these counts. A map associates each route or stop with an array containing its total and one count per displayed column. Changing **Rows** limits the table after aggregation, so the charts and totals still describe the full selection.

### 3.3 Directed and weighted graph

A station may serve several routes. Combining them into one vertex would hide the cost of a transfer. [Query 40](SQL/05_Graph_Construction/40_Graph_Vertex_Generation.sql) pairs a directional stop ID with a route ID. For example, `123N_1` and `123N_2` represent different routes at 72 St.

[Query 48](SQL/05_Graph_Construction/48_Graph_Construction.sql) uses `LEAD()` to pair consecutive stops within each scheduled trip. A travel edge stores the mean time from departure to the next arrival. A transfer edge uses the minimum nonnegative time from an eligible type 2 transfer rule. Both weights are in seconds.

### 3.4 Recursive connectivity analysis

[Query 49](SQL/06_Graph_Validation/49_Weak_Components.sql) adds reverse edges for this analysis only. It starts each vertex at itself, follows neighboring edges recursively and uses `UNION` to discard previously seen pairs. When no new pairs remain, the smallest reachable ID labels each component.

The largest component contains 1,979 vertices. Two components of 21 vertices each belong to route SI. This answers which vertices are connected when direction is ignored. A passenger’s journey must still respect directed edges.

## 4. My Contribution

I developed this project independently, combining my background in transportation engineering with the database management, programming, and data structures concepts I have learned during my Computer Science studies.

### 4.1 Project Definition and Research

- Selected the NYC subway as the subject of analysis.
- Defined the operational and analytical objectives.
- Identified and collected historical transit records and static GTFS datasets.
- Established the initial scope and long-term research objectives.

### 4.2 Database Design and SQL Analysis

- Applied relational database concepts learned in my Oracle database course to PostgreSQL.
- Designed and organized nine relational tables.
- Established primary keys, foreign keys, and integrity constraints.
- Developed, executed, and reviewed SQL analyses related to trip duration, service frequency, headways, station activity, and network connectivity.
- Investigated inconsistencies between historical and scheduled data.

[SQL Implementation](SQL/README.md)

### 4.3 Python Data Processing and Visualization

- Organized and processed historical records covering November 2026.
- Investigated duplicate identifiers, missing values, timestamp inconsistencies, and unmatched station records.
- Developed interactive tables, charts, and dashboard filters.
- Integrated geographic coordinates and scheduled network paths.
- Adopted an offline mapping alternative after encountering restrictions with the original street map provider.
- Tested and published the interactive dashboard using GitHub Pages.

[Python Notebooks](Notebooks/README.md)

### 4.4 Graph Design and Algorithmic Analysis

- Defined the representation of subway stops and routes as vertices.
- Established directed travel and transfer edges.
- Selected scheduled travel times and minimum transfer times as edge weights.
- Applied recursive SQL queries to investigate network connectivity.
- Evaluated graph density, vertex degrees, and edge consistency.
- Identified zero-weight transfers and considered their implications for future shortest-path implementation.

[Graph Validation](GRAPH_CHECKS.md)

### 4.5 Testing and Project Management

- Reviewed analytical results and investigated unexpected behavior.
- Compared dashboard totals across different filtering configurations.
- Verified the geographic representation of stations.
- Organized the GitHub repository and documented development milestones.
- Established future development priorities based on the project's findings and limitations.

I was responsible for the project's direction, analytical decisions, integration, and interpretation of results. I used ChatGPT throughout the development process, as described in Section 9.

## 5. Setup and Run Instructions

**Quick start.** Open the dashboard link above or download the repository, extract it and open `index.html` in a browser with JavaScript enabled. The November aggregates and station coordinates are embedded. No database, credentials or Python installation are needed to explore them.

**Rebuild the dashboard.** With Python 3.13 in a virtual environment, run the following from the repository root.

```bash
python -m pip install -r requirements.txt
```

Follow the [notebook input instructions](Notebooks/README.md), select the environment as the Jupyter kernel and run all cells in 02G. The final cell writes the dashboard to `WEB/`. Rebuilding November requires the 30 daily CSV pairs and GTFS stops. Route shapes are optional.

**Inspect the graph.** Open the [vertex CSV](RESULTS/40.%20Graph%20Vertex%20Generation.csv) and [edge CSV](RESULTS/48.%20Graph%20Construction.csv). To regenerate them from the source feed, follow the [PostgreSQL instructions](SQL/README.md). The raw feeds are separate.

## 6. Tests and Results

For each dashboard test, press **Reset** first. Use the full month unless the test specifies a different range.

| Case and input | Expected | Observed | Result |
|---|---|---|---|
| Main workflow — Trips by route | November total across all 30 routes | 224,865 trips, 30 routes | Pass |
| Change Columns to Weekday | Same total as Hour | 224,865 | Pass |
| Set Rows to Top 10 | 10 visible rows, unchanged total | 10 of 30, 224,865 trips | Pass |
| Set both hour limits to 08:00 | Only the peak hour contributes | 13,333 trips | Pass |
| Set From to Nov 30 and To to Nov 1 | Empty selection with guidance | “No matches” message | Pass |
| Press Reset after the reversed range | Restore all dates and routes | 224,865 trips, 30 routes | Pass |
| Select Departures by stop | Mapped plus unmatched equals 6,033,768 | 5,995,064 + 38,704 = 6,033,768 | Pass |

I investigated the difference between the map and the table by checking coordinate matches. The map covers 496 stations. The 38,704 departures without matching coordinates explain the entire difference.

[Graph checks](GRAPH_CHECKS.md) found no unknown endpoints or negative weights. The [SQL verification table](SQL/VERIFICATION.md) covers 53 results. Of these, 45 matched saved CSV values and eight were checked against the inventory for row counts and column names.

## 7. Demonstration

[View the annotated screenshots and run transcript](docs/DEMO.md). Start with the morning peak, narrow the hour range and switch to station departures. The final step follows two travel edges in the exported graph.

## 8. Complexity, Tradeoffs, and Limitations

For the dashboard table, let **N** be the grouped records scanned, **K** the matching routes or stops and **C** the displayed time columns. Assuming average constant-time map access, scanning and initializing the count arrays costs **O(N + KC)** time and **O(KC)** extra space. Sorting the groups adds **O(K log K)** time. This estimate excludes chart rendering and the embedded input.

The SQL connectivity query can retain **O(V²)** reachable pairs for **V** vertices. A traversal with adjacency lists and a visited set could identify components in **O(V + E)** time for **E** edges. The pilot uses about 0.34% of possible directed pairs, making adjacency lists a practical choice for the planned route search.

Transfer weights include 1,910 zero-cost edges. They do not guarantee instant transfers. The planned search will update predecessors only for strictly lower costs to avoid equal-cost cycles. Estimates will omit waiting time absent from the weights.

## 9. AI Use and Reflection

I used ChatGPT to draft and debug parts of the SQL, Python and dashboard code, organize recovered scripts, test results and revise documentation. The [SQL recovery notes](SQL/README.md#query-history-and-source-recovery) identify reconstructed queries and fragments.

After the initial street map returned HTTP 403 errors, I switched to a coordinate map with optional GTFS paths. I ran the November notebook and compared the trip and departure totals with the dashboard. ChatGPT also helped run the SQL comparisons and dashboard logic checks documented here.

ChatGPT also helped me identify and remove personal file paths associated with my OneDrive environment, replacing them with relative paths to improve portability, protect personal information, and facilitate project reproducibility on other computers.

Additionally, ChatGPT assisted me in developing a standalone HTML version of the interactive dashboard and configuring its deployment through GitHub Pages. This allowed users to explore the analytical results, interactive charts, filters, and geographic visualizations directly through a web browser without installing Python, configuring PostgreSQL, or accessing my personal files.

I learned why a station can require several vertices and why connectivity alone cannot establish a valid journey. I still need practice implementing priority queues and testing path reconstruction with zero-cost transfers. I also developed a better understanding of data portability, reproducibility, and interactive web visualization.

## 10. Sources and Credits

- [Subway Data NYC](https://subwaydata.nyc/) supplied historical trip and stop records.
- [MTA Developer Resources](https://www.mta.info/developers) supplied the subway schedule and coordinates.
- [GTFS Schedule Reference](https://gtfs.org/documentation/schedule/reference/) 

I used the to interpret the fields to support the analysis. 
- [PostgreSQL](https://www.postgresql.org/)
- [Python](https://www.python.org/)
- [pandas](https://pandas.pydata.org/)
- [Jupyter](https://jupyter.org/) 
- [listed dependencies](requirements.txt)

Map experiment.
- [OpenStreetMap contributors](https://www.openstreetmap.org/copyright)
- [tile usage policy](https://operations.osmfoundation.org/policies/tiles/)
  
- [Python heapq](https://docs.python.org/3/library/heapq.html) Python’s heapq inform the planned route search.
- [ChatGPT](https://chatgpt.com/) ChatGPT assistance is described in Section 9.

This independent academic project is unaffiliated with the MTA. Third-party resources retain their respective licenses and terms.

## 11. Future Enhancements

The [project roadmap](ROADMAP.md) describes plans for route search, street mapping and longer-term analysis. Ridership and revenue studies depend on access to suitable data.
