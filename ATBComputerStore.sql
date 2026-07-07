
DROP TABLE IF EXISTS PRODUCT;

CREATE TABLE PRODUCT (
    DEVICE_ID    TEXT PRIMARY KEY,
    NAME    TEXT NOT NULL,
    PRICE   INTEGER NOT NULL,
    COMPANY     TEXT NOT NULL
);


INSERT INTO PRODUCT (DEVICE_ID, NAME, PRICE, COMPANY) VALUES
('01758267', 'MOTHER BOARD',      3200, 'Gigabyte'),
('01827364', 'GRAPHIC CARD',      4500, 'NVIDIA'),
('01928374', 'ZIP DRIVE',          800, 'Sony'),
('01472939', 'KEY BOARD',          450, 'Microsoft'),
('38484830', 'Computer Charger',    50, 'HP'),
('38103493', 'EXTERNAL SPEAKER',   550, 'BOSE'),
('38193749', 'MONITOR',           5000, 'ACER'),
('77382999', 'DVD DRIVE',          900, 'LG'),
('02774839', 'CD DRIVE',           800, 'Dell'),
('18347772', 'PRINTER',           2600, 'HP'),
('05887392', 'REFILL CARTRIDGE',   350, 'HP'),
('28849283', 'MOUSE',              250, 'Logitech'),
('72245917', 'EXTERNAL HARD DRIVE',  1200, 'Seagate'),
('83086283', 'USB DRIVE',          150, 'SanDisk'),
('92836782', 'WIRELESS ROUTER',   1800, 'TP-Link'),
('69877238', 'WEB CAMERA',         700, 'Logitech'),
('38472652', 'SOUND CARD',        1500, 'Creative'),
('88827188', 'NETWORK CARD',      1200, 'Intel'),
('28738018', 'FIREWIRE CARD',      900, 'Belkin'),
('83773083', 'BLUETOOTH ADAPTER',  400, 'ASUS'),
('83637492', 'EXTERNAL SSD',       2500, 'Samsung'),
('68692638', 'INTERNAL SSD',       2000, 'Crucial'),
('30272938', 'CPU COOLER',         600, 'Cooler Master'),
('88727188', 'POWER SUPPLY UNIT',  1500, 'Corsair'),
('82038173', 'CASE FAN',           300, 'Noctua'),
('83749925', 'MOTHERBOARD STANDOFFS',  50, 'SilverStone'),
('92836492', 'CABLE MANAGEMENT KIT',  100, 'CableMod'),
('60167238', 'RGB LIGHTING STRIP',  200, 'NZXT'),
('38473618', 'THERMAL PASTE',       25, 'Arctic'),
('88381188', 'MONITOR ARM',         150, 'Ergotron'),
('28372173', 'KEYBOARD SWITCHES',   75, 'Cherry'),
('84019283', 'MOUSE PAD',           30, 'SteelSeries'),
('92837452', 'HEADSET STAND',       40, 'Razer'),
('38147238', 'USB HUB',             60, 'Anker'),
('91042721', 'EXTERNAL GPU ENCLOSURE',  300, 'Razer'),
('84949283', 'VR HEADSET',          800, 'Oculus'),
('93734712', 'GAMING CHAIR',       400, 'Secretlab'),
('75449283', 'CPU',                 600, 'Intel'),
('23683283', 'GPU',                1200, 'AMD'),
('86349432', 'RAM',                 200, 'Corsair'),
('46837652', 'SSD',                 150, 'Samsung'),
('35649742', 'HDD',                 100, 'Western Digital'),
('76349744', 'GAMING HEADSET',     100, 'HyperX'),
('54337753', 'GAMING CONTROLLER',  80, 'Logitech'),
('78482946', 'SPEAKER',        500, 'Bang & Olufsen'),
('836319283', 'EXTERNAL MICROPHONE',  250, 'Blue Microphones'),
('924567492', 'COMPUTER MICROPHONE',   150, 'Shure');



SELECT * FROM PRODUCT;



-- Products priced below 1000 AND made by a Cheap Chinese company
SELECT *
FROM PRODUCT
WHERE PRICE < 1000 OR COMPANY = 'ACER';

-- Products made by HP AND priced above 2000
SELECT *
FROM PRODUCT
WHERE COMPANY = 'HP' AND PRICE > 2000;

-- Products under 1000 that are made by cheap brands
SELECT *
FROM PRODUCT
WHERE PRICE < 100
  AND (COMPANY = 'Razer' OR COMPANY = 'ASUS' OR COMPANY = 'Logitech');



-- Find product names that begin with A
SELECT *
FROM PRODUCT
WHERE COMPANY LIKE 'A%';

-- Find product names that end with card
SELECT *
FROM PRODUCT
WHERE NAME LIKE '%CARD';

-- Find product names that contain the word PRINT
SELECT *
FROM PRODUCT
WHERE NAME LIKE '%BOARD%';




SELECT NAME, PRICE
FROM PRODUCT
WHERE PRICE = (
    SELECT MIN(PRICE)
    FROM PRODUCT
);


SELECT NAME, PRICE
FROM PRODUCT
WHERE PRICE = (
    SELECT MAX(PRICE)
    FROM PRODUCT
);



-- Change the price of the Charger
UPDATE PRODUCT
SET PRICE = 25
WHERE DEVICE_ID = '38484830';


-- Check the updated product
SELECT *
FROM PRODUCT
WHERE DEVICE_ID = '38484830';



-- Remove the ZIP DRIVE product from the table
DELETE FROM PRODUCT
WHERE DEVICE_ID = '01928374';

-- Display the remaining products
SELECT * FROM PRODUCT;
