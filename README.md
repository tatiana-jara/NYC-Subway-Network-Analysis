# NYC Subway | PostgreSQL pilot

The 53 results in the [verification table](VERIFICATION.md) cover November 17, 2026. The historical tables describe recorded service. The graph uses scheduled GTFS times. The monthly dashboard is separate.

## Folder guide

The folder number identifies the stage. Each of the 53 analysis scripts has the number of its result in the notebook inventory. Use the [result index](VERIFICATION.md) to jump to a script.

| Stage | Contents | Result numbers |
|---|---|---|
| [01 Database schema](01_Database_Schema.sql) | Create the nine tables in an empty database | Setup only |
| [02 Historical analysis](02_Historical_Analysis/) | Travel times, scheduling and departure intervals | 04–15 including subnumbers |
| [03 GTFS validation](03_GTFS_Validation/) | Stops, routes, trips, calendars and stop times | 16–35 |
| [04 Transfer analysis](04_Transfer_Analysis/) | Counts, stop references and transfer types | 36–38 |
| [05 Graph construction](05_Graph_Construction/) | Active services, vertices and weighted edges | 39, 40, 42, 44, 46, 48 |
| [06 Graph validation](06_Graph_Validation/) | Vertex, edge, connectivity and network checks | 41, 43, 45, 47, 49, 50 |
| [Archive](archive/) | Earlier table definitions and constraints | Reference only |

## Run an analysis

1. Use an empty PostgreSQL 18 database. From the SQL folder run `psql -X -v ON_ERROR_STOP=1 -d nyc_subway_pilot -f 01_Database_Schema.sql` once after creating the database. Skip this step if the tables already exist. Files in archive/ document earlier development and would duplicate existing objects.
2. Import only the historical trips and stop_times CSVs for November 17, in that order. Omit the generated stop_time_id when importing stop_times. The pilot contains 8,665 trips and 236,061 stop records. Several queries use every input row.
3. For the static tables use the matching NYC subway feed with a calendar covering November 1, 2026 through May 15, 2027. Import calendar, calendar_dates, routes, stops, trips, stop_times and transfers into their static_ tables in that order. Match columns by name. The pilot uses 29 static routes, 1,488 stops, 20,310 scheduled trips, 562,943 stop times and 613 transfers. Raw files are separate.
4. Open the selected SQL file in pgAdmin with public on the search path. Run the entire query, including its WITH clause. Each statement is independent.

## Reading the results

- Historical analysis covers durations, data quality, schedule changes, time interpretation and intervals. Query 08 uses New York local time. Query 09 groups the encoded trip prefix by hour. Output 11 uses the script labeled 10.3 in the earlier pilot. It and output 14 display timestamps in UTC.
- GTFS validation checks stop, route, calendar and trip data, including links to historical records. Query 27 reports 28 historical trips without matching static routes. Query 26 identifies their route as SS.
- Graph construction builds vertices from stop and route IDs. Query 40 exports vertices. Query 48 exports directed edges. Travel weights average scheduled seconds from departure to the next arrival. Transfer weights use nonnegative minimum seconds for type 2 transfers. Query 47 checks edges after filtering. IDs assigned by row number can change with the feed or sort order.
- 49_Weak_Components.sql ignores direction for the connectivity check and can use substantial memory. It returns one component with 1,979 vertices and two SI components with 21 vertices each. This does not establish directed reachability. 50_Network_Graph_Validation.sql corresponds to result 50. It reports 2,021 vertices and 13,858 edges. Shortest-path implementation remains separate.

## Verification

All 53 analysis statements ran against the pilot records in a temporary PostgreSQL 16.2 database. The schema came from PostgreSQL 18.7. Only for the test, the psql restriction lines and transaction_timeout setting were omitted for compatibility. The bundled schema is unchanged.

The notebook inventory lists 520,321 rows and 434 columns summed across 53 outputs. All row counts and column-name sets matched. For 45 outputs, saved CSV headers and row values also matched, including duplicate counts. Comparisons ignored row order, treated the exported NULL marker as an empty field and normalized different representations of numeric zero. Outputs 04–07 and 08.1–08.4 were checked against the inventory only. Two earlier copies labeled 10.1 and 13 contained other analyses. The comparisons used the copies with matching headers, 10(1).1 and 13(1).

## Query history and source recovery

The 53 numbered analysis scripts correspond to the 53 outputs listed in the notebook inventory. During development, I revised queries and checked results directly in pgAdmin. Some intermediate versions may not have been saved as separate SQL files or exported as CSV results. The numbering follows the saved outputs, so gaps in the sequence do not necessarily indicate missing analyses.

The scripts combine pgAdmin history, earlier project conversations and documented reconstructions. Formatting and file names have been standardized. Results 12 and 32 join recovered excerpts. For 15 the coefficient of variation expression was reconstructed from the route-level formula. For 35 the truncated final alias and FROM clause were completed. Queries 30 and 31 were reconstructed from the exported calendar results. Their unobserved branches may differ from the original code. Matching the pilot exports establishes agreement on these inputs only.