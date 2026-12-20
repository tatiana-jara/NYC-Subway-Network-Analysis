# Subway Network Graph Validation

This document summarizes the validation of two PostgreSQL exports generated during the NYC Subway Network Analysis project. The purpose is to verify graph integrity, vertex uniqueness, edge endpoint integrity and weight consistency before implementing Dijkstra’s shortest-path algorithm.

The planned shortest-path tests are documented in [README.md](README.md) and remain pending implementation.

## 	Validation Procedure

Open the CSV files in `RESULTS/` and use the filters described below. Keep identifier fields as text. Use `weight_seconds` for calculations.

| Input and check | Expected | Observed | Result |
|---|---|---|---|
| 40. Graph Vertex Generation · compare row count with distinct vertex_id count | Equal | 2,021 rows and 2,021 IDs | PASS |
| 48. Graph Construction · compare row count with distinct edge_id count | Equal | 13,858 rows and 13,858 IDs | PASS |
| Compare the union of from_vertex_id and to_vertex_id with the vertex table | Every endpoint exists | 2,021 endpoint IDs, 0 unmatched | PASS |
| Group edges by edge_type | Travel and transfer counts sum to all edges | 2,074 travel + 11,784 transfer = 13,858 | PASS |
| Count numeric weights and check minimum weight_seconds | All present, minimum at least 0 | 13,858 numeric weights, minimum 0 | PASS |
| Group by ordered endpoint pair and count groups with more than one row | No repeated directed pairs in this export | 0 | PASS |

## 	Zero-Weight Transfer Analysis

Filtering weight_seconds to zero returns 1,910 transfer edges. At 72 St, edges 146 and 153 connect 123N_1 and 123N_2 in opposite directions at zero cost. This makes a useful test for equal-cost cycles. A zero weight is a model value and does not prove a passenger can change trains instantly.

## 	Manual Path Cost Verification

Filter edge_id to 3 and 7. Edge 3 connects Van Cortlandt Park-242 St to 238 St. Edge 7 continues to 231 St. Both use route 1 southbound. The path costs 90 + 90 = 180 seconds. This is the target for the routing test.

The vertex export contains 496 distinct `parent_station` values and 29 route IDs. The pilot graph is based on November 17, 2026, while the historical dashboard covers November 1–30, 2026. Dashboard filters do not modify the graph weights.
