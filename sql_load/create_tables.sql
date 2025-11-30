
CREATE TABLE IF NOT EXISTS lego_sets_data_dictionary
(Field	TEXT,
"description" TEXT);

CREATE TABLE IF NOT EXISTS lego_sets 
(
set_id	TEXT NOT NULL PRIMARY KEY,
name	TEXT,
year	INT,
theme	TEXT,
subtheme TEXT NULL,	
themeGroup	TEXT NULL,
category	TEXT,
pieces	INT NULL,
minifigs	INT NULL,
agerange_min	INT NULL,
US_retailPrice	NUMERIC NULL,
bricksetURL	TEXT,
thumbnailURL	TEXT NULL,
imageURL TEXT NULL
);

CREATE INDEX idx_year ON lego_sets (year);

