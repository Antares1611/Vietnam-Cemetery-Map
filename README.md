# Vietnam Cemetery Distribution Map (OSM & QGIS)

![Map of Cemetery in Vietnam](outputs/Map_of_Cemetery_in_Vietnam.png)

## Overview
Created for the **#30DayMapChallenge**, this project extracts, cleans, and maps **2,451 cemeteries and graveyards** across Vietnam using **OpenStreetMap (OSM)** data via the Overpass Turbo API (November 4, 2025).

Rather than relying on raw counts, the analysis normalizes facility counts by **population (sites per 10,000 residents)** across post-merger provincial boundaries (34 provinces/cities) to make fair regional comparisons.

## Key Analytical Findings
- **Why Normalization Matters (Raw Count vs. Per Capita):** Khánh Hòa (post-merger) and Cần Thơ (post-merger) have nearly identical raw counts (**72** vs. **76** sites). However, Cần Thơ serves **4,199,788** residents—nearly **1.9×** Khánh Hòa's **2,243,553** residents—meaning raw counts alone are misleading.
- **Highest Ratios:** **Quảng Trị** and **Huế** lead the country at approximately **1.0 site per 10,000 residents**.
- **Urban Land Pressure:** Despite having the largest population, **Ho Chi Minh City** records only **0.13 sites per 10,000 residents** (ranked **16th** nationwide), reflecting urban land scarcity, relocation of large cemeteries to neighboring provinces, and the rise of cremation/columbarium facilities.

## Top Provinces Snapshot (Preview)
| Province / City | Total Sites | Population | Sites per 10,000 Residents |
| :--- | :---: | :---: | :---: |
| Cần Thơ (post-merger) | 76 | 4,199,788 | 0.18 |
| Khánh Hòa (post-merger) | 72 | 2,243,553 | 0.32 |

*View the full dataset inline: [`data/Cemetery_AttributeTable.csv`](data/Cemetery_AttributeTable.csv)*

## Data Limitations & OSM Quality Notes
- **Crowdsourced Digital Footprint:** Because OSM is community-mapped, this dataset reflects *mapped digital footprint* as of November 2025—not an official government census.
- **Data Gaps:** Provinces showing zero or very low counts do not necessarily lack cemeteries; they indicate under-mapped areas that need additional local OSM contributions.
- **Feature Scope:** Captures designated, named, or bounded cemeteries (`landuse=cemetery`, `amenity=grave_yard`). Small, scattered household or garden graves common in Vietnam are not systematically represented on international map platforms.
- **Macro Trend Value:** With **2,400+ mapped features**, the dataset remains reliable for identifying broad urban–rural spatial patterns and highlighting where digitization efforts are most needed.

## Tools, Sources & Workflow
- **Software:** QGIS 3.36 | **Basemap:** Esri Dark (via HCMGIS plugin)
- **Boundary Data:** Vietnam 34 post-merger administrative boundaries (`gisvn.com` / `.shp`, `.kml`, `GeoJSON`)
- **Attribution:** `© OpenStreetMap contributors | 2025`
- **Workflow:**
  1. Extracted `node`, `way`, and `relation` geometries via Overpass Turbo API (`queries/vietnam_cemetery_overpass.ql`).
  2. Converted polygon features to centroids and merged with point nodes into a unified **GeoPackage (`.gpkg`)**.
  3. Aggregated counts per province and computed per-10,000-resident ratios in QGIS Field Calculator.
  4. Styled and exported at **1:7,500,000** scale (`outputs/`).
