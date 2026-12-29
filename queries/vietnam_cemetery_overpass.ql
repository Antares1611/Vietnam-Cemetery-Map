[out:json][timeout:180];

// Define the area for Vietnam using its unique ISO code
area["ISO3166-1"="VN"][admin_level=2]->.searchArea;

// Gather all nodes, ways, and relations that are
// cemeteries or graveyards within that area
(
  node[landuse=cemetery](area.searchArea);
  way[landuse=cemetery](area.searchArea);
  rel[landuse=cemetery](area.searchArea);
  
  node[amenity=grave_yard](area.searchArea);
  way[amenity=grave_yard](area.searchArea);
  rel[amenity=grave_yard](area.searchArea);
);

// Output the results with their geometry
out geom;
