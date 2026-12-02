-- List all bands whose main style is Glam rock,
-- ranked by lifespan (in years, up to 2024), longest first
SELECT band_name, IFNULL(split , 2024) - formed AS lifespan
FROM metal_bands
WHERE style LIKE '%Glam rock%'
ORDER BY lifespan DESC;
