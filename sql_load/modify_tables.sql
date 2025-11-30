
COPY lego_sets_data_dictionary
FROM '/Users/nohemiflores/Documents/LEGO_Sets/CSV_files/lego_sets_data_dictionary.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY lego_sets_data_dictionary
FROM '/Users/nohemiflores/Documents/LEGO_Sets/CSV_files/lego_sets.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8', NULL '');



