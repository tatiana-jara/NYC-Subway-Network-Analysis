# Verification by result

Folder numbers indicate project stages. File numbers follow the 01A notebook inventory. Select the linked script to inspect the source. CSV means the headers and all rows matched after normalization, regardless of order. Inventory means the row count and column names matched. See [verification notes](README.md#verification).

| Result | SQL file | Rows | Columns | Comparison | Source |
|---|---|---:|---:|---|---|
| 04. Trip Duration Analysis | [04_Trip_Duration.sql](02_Historical_Analysis/04_Trip_Duration.sql) | 8,662 | 3 | Inventory | Chat history |
| 05. Data Quality Analysis | [05_Data_Quality.sql](02_Historical_Analysis/05_Data_Quality.sql) | 7 | 6 | Inventory | Chat history |
| 06. Average Trip Duration by Route | [06_Duration_by_Route.sql](02_Historical_Analysis/06_Duration_by_Route.sql) | 30 | 5 | Inventory | Chat history |
| 07. Operational Changes Analysis | [07_Operational_Changes.sql](02_Historical_Analysis/07_Operational_Changes.sql) | 30 | 6 | Inventory | Chat history |
| 08. Service Frequency Analysis | [08_Service_Frequency.sql](02_Historical_Analysis/08_Service_Frequency.sql) | 24 | 2 | CSV | Chat history |
| 08.1. Full Timestamp Validation | [08.1_Full_Timestamp_Validation.sql](02_Historical_Analysis/08.1_Full_Timestamp_Validation.sql) | 2 | 2 | Inventory | Chat history |
| 08.2. Timestamp Anomaly Analysis | [08.2_Timestamp_Anomaly_Analysis.sql](02_Historical_Analysis/08.2_Timestamp_Anomaly_Analysis.sql) | 44 | 8 | Inventory | Chat history |
| 08.3. Timestamp Interpretation | [08.3_Timestamp_Interpretation.sql](02_Historical_Analysis/08.3_Timestamp_Interpretation.sql) | 24 | 3 | Inventory | Chat history |
| 08.4. Timestamp Validation | [08.4_Timestamp_Validation.sql](02_Historical_Analysis/08.4_Timestamp_Validation.sql) | 30 | 7 | Inventory | Chat history |
| 09. Final Service Frequency Analysis | [09_Final_Service_Frequency_Analysis.sql](02_Historical_Analysis/09_Final_Service_Frequency_Analysis.sql) | 24 | 2 | CSV | Chat history |
| 10. Scheduled Trip Start Headway | [10_Scheduled_Trip_Start_Headway.sql](02_Historical_Analysis/10_Scheduled_Trip_Start_Headway.sql) | 8,605 | 6 | CSV | Chat history |
| 10.1 Service Day Validation | [10.1_Service_Day_Validation.sql](02_Historical_Analysis/10.1_Service_Day_Validation.sql) | 2 | 4 | CSV | Chat history |
| 10.2 Service Day Validation | [10.2_Service_Day_Validation.sql](02_Historical_Analysis/10.2_Service_Day_Validation.sql) | 2 | 6 | CSV | Chat history |
| 11. Corrected Scheduled Trip Start Headway | [11_Trip_Start_Headways.sql](02_Historical_Analysis/11_Trip_Start_Headways.sql) | 8,605 | 6 | CSV | Chat history |
| 12. Headway Statistical Analysis by Route | [12_Headway_Statistics.sql](02_Historical_Analysis/12_Headway_Statistics.sql) | 60 | 11 | CSV | Joined excerpts |
| 13. Station Departure Activity | [13_Station_Activity.sql](02_Historical_Analysis/13_Station_Activity.sql) | 1,004 | 4 | CSV | Chat history |
| 14. Station-Level Headway Analysis | [14_Station_Headways.sql](02_Historical_Analysis/14_Station_Headways.sql) | 229,408 | 7 | CSV | Chat history |
| 15. Station-Level Statistical Analysis | [15_Station-Level_Statistical_Analysis.sql](02_Historical_Analysis/15_Station-Level_Statistical_Analysis.sql) | 2,184 | 13 | CSV | Partial reconstruction |
| 16. Static Stops Data Validation | [16_Static_Stops_Data_Validation.sql](03_GTFS_Validation/16_Static_Stops_Data_Validation.sql) | 1 | 1 | CSV | Chat history |
| 17. Station and Stop Classification | [17_Station_and_Stop_Classification.sql](03_GTFS_Validation/17_Station_and_Stop_Classification.sql) | 2 | 4 | CSV | Chat history |
| 18. Stop ID Matching Validation | [18_Stop_ID_Matching_Validation.sql](03_GTFS_Validation/18_Stop_ID_Matching_Validation.sql) | 1 | 4 | CSV | Chat history |
| 19. Unmatched Stop Investigation | [19_Unmatched_Stop_Investigation.sql](03_GTFS_Validation/19_Unmatched_Stop_Investigation.sql) | 30 | 5 | CSV | Chat history |
| 20. Record-Level Matching Validation | [20_Record-Level_Matching_Validation.sql](03_GTFS_Validation/20_Record-Level_Matching_Validation.sql) | 1 | 5 | CSV | Chat history |
| 21. Station Activity with Station Names | [21_Station_Activity_with_Station_Names.sql](03_GTFS_Validation/21_Station_Activity_with_Station_Names.sql) | 1,004 | 10 | CSV | Chat history |
| 22. Parent Station Activity Analysis | [22_Parent_Station_Activity_Analysis.sql](03_GTFS_Validation/22_Parent_Station_Activity_Analysis.sql) | 496 | 9 | CSV | Chat history |
| 23. Parent Station Relationship Validation | [23_Parent_Station_Relationship_Validation.sql](03_GTFS_Validation/23_Parent_Station_Relationship_Validation.sql) | 1 | 6 | CSV | Chat history |
| 24. Static Routes Data Validation | [24_Static_Routes_Data_Validation.sql](03_GTFS_Validation/24_Static_Routes_Data_Validation.sql) | 1 | 5 | CSV | Chat history |
| 25. Route ID Matching Validation | [25_Route_ID_Matching_Validation.sql](03_GTFS_Validation/25_Route_ID_Matching_Validation.sql) | 1 | 4 | CSV | Chat history |
| 26. Unmatched Route Investigation | [26_Unmatched_Route_Investigation.sql](03_GTFS_Validation/26_Unmatched_Route_Investigation.sql) | 1 | 5 | CSV | Chat history |
| 27. Trip-Level Route Matching Validation | [27_Trip-Level_Route_Matching_Validation.sql](03_GTFS_Validation/27_Trip-Level_Route_Matching_Validation.sql) | 1 | 5 | CSV | Chat history |
| 28. Static Trips Data Validation | [28_Static_Trips_Data_Validation.sql](03_GTFS_Validation/28_Static_Trips_Data_Validation.sql) | 1 | 10 | CSV | Chat history |
| 29. Scheduled Trips by Route and Service Type | [29_Scheduled_Trips_by_Route_and_Service_Type.sql](03_GTFS_Validation/29_Scheduled_Trips_by_Route_and_Service_Type.sql) | 29 | 6 | CSV | Chat history |
| 30. Static Calendar Data Validation | [30_Calendar.sql](03_GTFS_Validation/30_Calendar.sql) | 3 | 13 | CSV | Reconstruction |
| 31. Static Calendar Dates Data Validation | [31_Calendar_Exceptions.sql](03_GTFS_Validation/31_Calendar_Exceptions.sql) | 10 | 6 | CSV | Reconstruction |
| 32. Historical Date Service Availability Analysis | [32_Service_Availability.sql](03_GTFS_Validation/32_Service_Availability.sql) | 1 | 5 | CSV | Joined excerpts |
| 33. Static Stop Times Data Validation | [33_Static_Stop_Times_Data_Validation.sql](03_GTFS_Validation/33_Static_Stop_Times_Data_Validation.sql) | 1 | 11 | CSV | Chat history |
| 34. Static Stop Times Referential Integrity Validation | [34_Static_Stop_Times_Referential_Integrity_Validation.sql](03_GTFS_Validation/34_Static_Stop_Times_Referential_Integrity_Validation.sql) | 1 | 7 | CSV | Chat history |
| 35. Stop Sequence and Temporal Consistency Validation | [35_Stop_Sequence_and_Temporal_Consistency_Validation.sql](03_GTFS_Validation/35_Stop_Sequence_and_Temporal_Consistency_Validation.sql) | 1 | 9 | CSV | Completed fragment |
| 36. Static Transfers Data Validation | [36_Static_Transfers_Data_Validation.sql](04_Transfer_Analysis/36_Static_Transfers_Data_Validation.sql) | 1 | 13 | CSV | pgAdmin |
| 37. Static Transfers Referential Integrity Validation | [37_Transfer_Referential_Integrity.sql](04_Transfer_Analysis/37_Transfer_Referential_Integrity.sql) | 1 | 7 | CSV | pgAdmin |
| 38. Transfer Type Analysis | [38_Transfer_Type_Analysis.sql](04_Transfer_Analysis/38_Transfer_Type_Analysis.sql) | 1 | 12 | CSV | pgAdmin |
| 39. Active Service Stop Times Analysis | [39_Active_Services.sql](05_Graph_Construction/39_Active_Services.sql) | 1 | 7 | CSV | pgAdmin |
| 40. Graph Vertex Generation | [40_Graph_Vertex_Generation.sql](05_Graph_Construction/40_Graph_Vertex_Generation.sql) | 2,021 | 9 | CSV | pgAdmin |
| 41. Graph Vertex Validation | [41_Vertex_Validation.sql](06_Graph_Validation/41_Vertex_Validation.sql) | 1 | 11 | CSV | pgAdmin |
| 42. Graph Travel Edge Generation | [42_Travel_Records.sql](05_Graph_Construction/42_Travel_Records.sql) | 230,238 | 12 | CSV | pgAdmin |
| 43. Graph Travel Edge Validation | [43_Travel_Record_Validation.sql](06_Graph_Validation/43_Travel_Record_Validation.sql) | 1 | 15 | CSV | pgAdmin |
| 44. Graph Travel Edge Weight Aggregation | [44_Travel_Weight_Aggregation.sql](05_Graph_Construction/44_Travel_Weight_Aggregation.sql) | 2,074 | 17 | CSV | pgAdmin |
| 45. Aggregated Travel Edge Validation | [45_Aggregated_Travel_Validation.sql](06_Graph_Validation/45_Aggregated_Travel_Validation.sql) | 1 | 18 | CSV | pgAdmin |
| 46. Graph Transfer Edge Generation | [46_Transfer_Edges.sql](05_Graph_Construction/46_Transfer_Edges.sql) | 11,784 | 14 | CSV | pgAdmin |
| 47. Graph Transfer Edge Validation | [47_Transfer_Edge_Validation.sql](06_Graph_Validation/47_Transfer_Edge_Validation.sql) | 1 | 21 | CSV | pgAdmin |
| 48. Graph Construction | [48_Graph_Construction.sql](05_Graph_Construction/48_Graph_Construction.sql) | 13,858 | 14 | CSV | pgAdmin |
| 49. Graph Connectivity Validation | [49_Weak_Components.sql](06_Graph_Validation/49_Weak_Components.sql) | 3 | 8 | CSV | pgAdmin |
| 50. Graph Network Statistics | [50_Network_Graph_Validation.sql](06_Graph_Validation/50_Network_Graph_Validation.sql) | 1 | 25 | CSV | pgAdmin |
