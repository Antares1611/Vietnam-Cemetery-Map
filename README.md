# Vietnam Cemetery Distribution Map (OSM & QGIS)

![Map of Cemetery in Vietnam](outputs/vietnam_cemetery_preview.png)

*Full high-resolution PDF: [Map_of_Cemetery_in_Vietnam.pdf](outputs/Map_of_Cemetery_in_Vietnam.pdf)*

## Overview
Created for the **#30DayMapChallenge**, this project extracts, cleans, and visualizes the spatial distribution of **2,451 cemeteries and graveyards** across Vietnam using **OpenStreetMap (OSM)** data via the Overpass Turbo API (data snapshot: November 2025).

It calculates the normalized cemetery ratio (**per 10,000 residents**) across post-merger provincial boundaries to highlight regional land-use differences.

## Key Findings
- **Total Mapped Sites:** 2,451 cemeteries and graveyards (`landuse=cemetery` and `amenity=grave_yard`).
- **Highest Density:** Quảng Trị and Huế lead the country at **~1.0 site per 10,000 residents**.
- **Urban Land Constraint:** Ho Chi Minh City, despite having the largest population, has only **~0.13 sites per 10,000 residents** (ranked 16th nationwide).

## Data Extraction & QGIS Workflow
1. **Overpass API Query (`queries/vietnam_cemetery_overpass.ql`):**
   - Filtered Vietnam's national boundary using `ISO3166-1="VN"` (`admin_level=2`).
   - Extracted all `node`, `way`, and `relation` geometries tagged with `landuse=cemetery` or `amenity=grave_yard` (`out geom;`).
2. **Geometry Standardization & QA/QC (QGIS):**
   - Converted polygon features (`way` / `relation`) to centroids and merged them with `node` points into a unified **GeoPackage (`.gpkg`)** layer to avoid Shapefile attribute truncation.
3. **Spatial Aggregation & Normalization:**
   - Performed a point-in-polygon count against provincial boundaries (`vnm_adm1`).
   - Calculated cemetery density per 10,000 residents via the QGIS Field Calculator.
4. **Cartographic Layout:**
   - Designed in QGIS Print Layout at **1:7,500,000** scale with clear attribution (`© OpenStreetMap contributors | 2025`).

## Repository Structure
- `queries/` — Overpass Turbo QL script for extracting OSM cemetery features.
- `data/` — Aggregated attribute table (`Cemetery_AttributeTable.xlsx`).
- `outputs/` — Final PDF map export and PNG preview.
