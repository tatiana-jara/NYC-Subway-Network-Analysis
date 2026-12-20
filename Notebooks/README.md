# NYC Subway notebooks

[Open the November 2026 dashboard](https://tatiana-jara.github.io/NYC-Subway-Network-Analysis/)

To explore the published results, open the link or download the repository's index.html and open it in a browser. Choose **Departures by stop** for the interactive map.

## Rebuild the dashboard

1. From the repository root, run `python -m pip install -r requirements.txt` in a virtual environment. Select that environment as the notebook kernel in VS Code with Jupyter support.
2. Put matching daily trips and stop_times CSV files from [Subway Data NYC](https://subwaydata.nyc/) in `DATA/HISTORICAL/2026/11/`. For example, use `subwaydatanyc_2026-11-17_trips.csv` and `subwaydatanyc_2026-11-17_stop_times.csv`. A single pair produces a partial month.
3. Put the corresponding [MTA subway GTFS](https://www.mta.info/developers) file `stops.txt` in `DATA/gtfs_subway/`. Add `shapes.txt` for the track overlay. Results may vary with the feed version.
4. Open [02G](02G_Subway_Full_Dashboard.ipynb) and run all cells. The final cell writes an HTML file to `WEB/`. The separate zoom button opens only the map.

The published dashboard covers 30 days, 224,865 eligible trips and 6,033,768 recorded stop departures. Of those departures, 38,704 lack matching coordinates and remain in the table. Counts measure recorded service, not ridership.

## Other notebooks

- **01B** validates the full historical data, SQL exports in `RESULTS/` and static GTFS files. It requires separate inputs and is independent of 02G.
- **02** explores service by route, time and stop.
- **02B**, **02C** and **02F** document earlier versions of the pivot tables, browser dashboard and offline map. They can be skipped when running 02G.

The raw feeds and SQL exports are separate from these notebooks.
