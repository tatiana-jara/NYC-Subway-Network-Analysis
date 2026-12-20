# November service explorer | Walkthrough

[Open the dashboard](https://tatiana-jara.github.io/NYC-Subway-Network-Analysis/) or open the repository’s index.html locally. Use a desktop browser and press **Reset**. The screenshots show the November 2026 dashboard exported from notebook 02G.

## 1. Find the busiest hour

![Trip dashboard with the November date range, four summary cards, hourly curve and route ranking](trips.webp)

**Read the cards from left to right.** The dashboard assigns 224,865 eligible trips to their first recorded departure. Dividing by 30 file dates gives 7,495.5 per day. The orange point marks 08:00 with 13,333 trips across the month. The right panel ranks route L first with 15,643 trips.

**Check the filter.** Set First hour and Last hour to 08:00. The total should now equal the original peak count. Press Reset, then set Rows to Top 10. The total stays at 224,865 because the dashboard applies the row limit after grouping the data.

## 2. Reconcile the station map with the table

Press **Reset**, select **Departures by stop** under Measure and scroll below the charts.

![Station map showing departure coverage above 496 stations and the complete stop total below](stations.webp)

**Compare the figures above and below the map.** The markers account for 5,995,064 departures. Another 38,704 have no matching coordinates. The table retains them, bringing the total to 6,033,768. A directional stop ID is different from a parent station, so the table’s 1,030 stop IDs need not equal the 496 mapped stations.

Use the station menu to focus on a location. Toggle **Static GTFS network** to distinguish scheduled paths from the recorded departures represented by circles.

## 3. Repeat the dashboard checks

The transcript below records the filtering logic from the exported HTML. It was exercised in Node.js with simulated page controls. The two screenshots above are from the original browser run. To repeat these checks manually, start each numbered line with Reset except line 6.

| Step | Input | Output |
|---|---|---|
| 1 | Default view | 224,865 trips · Showing 30 of 30 rows |
| 2 | Columns → Weekday | 224,865 trips · Showing 30 of 30 rows |
| 3 | Rows → Top 10 | 224,865 trips · Showing 10 of 30 rows |
| 4 | From 08:00 through 08:00 using the hour controls | 13,333 trips · Showing 29 of 29 rows |
| 5 | From Nov 30, To Nov 1 | No matches. Check date and hour ranges or press Reset. |
| 6 | Reset after step 5 | 224,865 trips · Showing 30 of 30 rows |
| 7 | Measure → Departures by stop | 6,033,768 stop departures · Showing 30 of 1030 rows |

## 4. Trace two edges by hand

Open the [edge export](../RESULTS/48.%20Graph%20Construction.csv) and filter edge_id to 3 and 7. The November 17 scheduled graph is independent of the dashboard filters.

| Edge | From | To | Seconds |
|---|---|---|---:|
| 3 | Van Cortlandt Park–242 St | 238 St | 90 |
| 7 | 238 St | 231 St | 90 |

The destination of edge 3 is the origin of edge 7. This path costs 180 seconds, or 3 minutes. The calculation verifies a path cost without establishing that it is the minimum.

[Return to the project](../README.md)
