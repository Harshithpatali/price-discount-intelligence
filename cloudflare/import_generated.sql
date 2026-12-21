INSERT OR IGNORE INTO products (normalized_title) VALUES ('apple iphone 16 128 gb: 5g mobile phone with camera control, a18 chip and a big boost in battery life. works with airpods; ultramarine');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'apple iphone 16 128 gb: 5g mobile phone with camera control, a18 chip and a big boost in battery life. works with airpods; ultramarine'),
                'amazon', 'amazon|apple iphone 16 128 gb: 5g mobile phone with camera control, a18 chip and a big boost in battery life. works with airpods; ultramarine', 'Apple iPhone 16 128 GB: 5G Mobile Phone with Camera Control, A18 Chip and a Big Boost in Battery Life. Works with AirPods; Ultramarine', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|apple iphone 16 128 gb: 5g mobile phone with camera control, a18 chip and a big boost in battery life. works with airpods; ultramarine'),
                75900.0, 4.5, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('iphone 18 pro max (512 gb) - silver');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'iphone 18 pro max (512 gb) - silver'),
                'amazon', 'amazon|iphone 18 pro max (512 gb) - silver', 'iPhone 18 Pro Max (512 GB) - Silver', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|iphone 18 pro max (512 gb) - silver'),
                204900.0, 4.7, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('realme narzo 100 lite 5g (frost silver,4gb+128gb) | 7000mah titan battery | 4 years, zero lag | 144 hz ultra smooth display | 6 nm octa-core 5g chipset | color pop design | vc cooling');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'realme narzo 100 lite 5g (frost silver,4gb+128gb) | 7000mah titan battery | 4 years, zero lag | 144 hz ultra smooth display | 6 nm octa-core 5g chipset | color pop design | vc cooling'),
                'amazon', 'https://www.amazon.in/realme-7000mAh-Battery-Display-Octa-core/dp/B0GTRHJYYF/ref=sr_1_3?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-3', 'realme narzo 100 Lite 5G (Frost Silver,4GB+128GB) | 7000mAh Titan Battery | 4 Years, Zero Lag | 144 Hz Ultra Smooth Display | 6 nm Octa-core 5G Chipset | Color Pop Design | VC Cooling', 'https://www.amazon.in/realme-7000mAh-Battery-Display-Octa-core/dp/B0GTRHJYYF/ref=sr_1_3?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-3'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/realme-7000mAh-Battery-Display-Octa-core/dp/B0GTRHJYYF/ref=sr_1_3?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-3'),
                15499.0, 4.0, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('motorola g06 power (pantone laurel oak, 4gb ram, 64gb storage) | 6.88" 120hz display | 50mp camera | helio g81 ultra processor | 7000mah battery | android 15');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'motorola g06 power (pantone laurel oak, 4gb ram, 64gb storage) | 6.88" 120hz display | 50mp camera | helio g81 ultra processor | 7000mah battery | android 15'),
                'amazon', 'https://www.amazon.in/Motorola-Pantone-Storage-Display-Processor/dp/B0FVW9B8GQ/ref=sr_1_4?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-4', 'Motorola G06 Power (Pantone Laurel Oak, 4GB RAM, 64GB Storage) | 6.88" 120Hz Display | 50MP Camera | Helio G81 Ultra Processor | 7000mAh Battery | Android 15', 'https://www.amazon.in/Motorola-Pantone-Storage-Display-Processor/dp/B0FVW9B8GQ/ref=sr_1_4?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-4'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Motorola-Pantone-Storage-Display-Processor/dp/B0FVW9B8GQ/ref=sr_1_4?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-4'),
                12299.0, 3.8, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('apple iphone 17 pro max 256 gb: 17.42 cm (6.9″) display with promotion, a19 pro chip, best battery life in any iphone ever, pro fusion camera system, center stage front camera; silver');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'apple iphone 17 pro max 256 gb: 17.42 cm (6.9″) display with promotion, a19 pro chip, best battery life in any iphone ever, pro fusion camera system, center stage front camera; silver'),
                'amazon', 'amazon|apple iphone 17 pro max 256 gb: 17.42 cm (6.9″) display with promotion, a19 pro chip, best battery life in any iphone ever, pro fusion camera system, center stage front camera; silver', 'Apple iPhone 17 Pro Max 256 GB: 17.42 cm (6.9″) Display with Promotion, A19 Pro Chip, Best Battery Life in Any iPhone Ever, Pro Fusion Camera System, Center Stage Front Camera; Silver', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|apple iphone 17 pro max 256 gb: 17.42 cm (6.9″) display with promotion, a19 pro chip, best battery life in any iphone ever, pro fusion camera system, center stage front camera; silver'),
                145900.0, 4.7, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('iphone duo (256 gb) - night sky');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'iphone duo (256 gb) - night sky'),
                'amazon', 'amazon|iphone duo (256 gb) - night sky', 'iPhone Duo (256 GB) - Night Sky', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|iphone duo (256 gb) - night sky'),
                299900.0, 3.1, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('lava bold n4 pro (stardust blue, 4gb ram, 64gb storage) | 7000mah battery | 18w fast charge | 13mp rear camera | 6.75" hd+ display | military grade protection | clean android 16 | free service @ home');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'lava bold n4 pro (stardust blue, 4gb ram, 64gb storage) | 7000mah battery | 18w fast charge | 13mp rear camera | 6.75" hd+ display | military grade protection | clean android 16 | free service @ home'),
                'amazon', 'https://www.amazon.in/Lava-Stardust-Storage-Military-Protection/dp/B0HSW57NS8/ref=sr_1_7?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-7', 'Lava Bold N4 Pro (Stardust Blue, 4GB RAM, 64GB Storage) | 7000mAh Battery | 18W Fast Charge | 13MP Rear Camera | 6.75" HD+ Display | Military Grade Protection | Clean Android 16 | Free Service @ Home', 'https://www.amazon.in/Lava-Stardust-Storage-Military-Protection/dp/B0HSW57NS8/ref=sr_1_7?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-7'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Lava-Stardust-Storage-Military-Protection/dp/B0HSW57NS8/ref=sr_1_7?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-7'),
                10499.0, NULL, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('motorola g06 (tapestry, 4gb ram, 64gb storage)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'motorola g06 (tapestry, 4gb ram, 64gb storage)'),
                'amazon', 'https://www.amazon.in/Motorola-G06-Tapestry-64GB-Storage/dp/B0FVWCT477/ref=sr_1_8?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-8', 'Motorola G06 (Tapestry, 4GB RAM, 64GB Storage)', 'https://www.amazon.in/Motorola-G06-Tapestry-64GB-Storage/dp/B0FVWCT477/ref=sr_1_8?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-8'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Motorola-G06-Tapestry-64GB-Storage/dp/B0FVWCT477/ref=sr_1_8?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-8'),
                12299.0, 3.9, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('iphone 18 pro (256 gb) - burgundy');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'iphone 18 pro (256 gb) - burgundy'),
                'amazon', 'amazon|iphone 18 pro (256 gb) - burgundy', 'iPhone 18 Pro (256 GB) - Burgundy', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|iphone 18 pro (256 gb) - burgundy'),
                164900.0, 4.8, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('apple iphone 17 512 gb: 15.93 cm (6.3″) display with promotion, a19 chip, center stage front camera for smarter group selfies, improved scratch resistance, all-day battery life; white');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'apple iphone 17 512 gb: 15.93 cm (6.3″) display with promotion, a19 chip, center stage front camera for smarter group selfies, improved scratch resistance, all-day battery life; white'),
                'amazon', 'amazon|apple iphone 17 512 gb: 15.93 cm (6.3″) display with promotion, a19 chip, center stage front camera for smarter group selfies, improved scratch resistance, all-day battery life; white', 'Apple iPhone 17 512 GB: 15.93 cm (6.3″) Display with Promotion, A19 Chip, Center Stage Front Camera for Smarter Group Selfies, Improved Scratch Resistance, All-Day Battery Life; White', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|apple iphone 17 512 gb: 15.93 cm (6.3″) display with promotion, a19 chip, center stage front camera for smarter group selfies, improved scratch resistance, all-day battery life; white'),
                119990.0, 4.7, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zeno 100 lite | unisoc octa-core processor | 2gb + 4gb ram 64gb storage | 5000mah battery | 6.6" hd+ 90hz display | dts sound | titanium gold');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zeno 100 lite | unisoc octa-core processor | 2gb + 4gb ram 64gb storage | 5000mah battery | 6.6" hd+ 90hz display | dts sound | titanium gold'),
                'amazon', 'https://www.amazon.in/Zeno-100-Lite-Octa-Core-Processor/dp/B0H8NW369M/ref=sr_1_12?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-12', 'Zeno 100 Lite | UNISOC Octa-Core Processor | 2GB + 4GB RAM 64GB Storage | 5000mAh Battery | 6.6" HD+ 90Hz Display | DTS Sound | Titanium Gold', 'https://www.amazon.in/Zeno-100-Lite-Octa-Core-Processor/dp/B0H8NW369M/ref=sr_1_12?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-12'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Zeno-100-Lite-Octa-Core-Processor/dp/B0H8NW369M/ref=sr_1_12?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-12'),
                7999.0, 3.2, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('oppo a6 5g smartphone 4+128gb blue with no cost emi');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'oppo a6 5g smartphone 4+128gb blue with no cost emi'),
                'amazon', 'https://www.amazon.in/OPPO-Smartphone-6-75-inch-Dimensity-Processor/dp/B0HGM5D5GX/ref=sr_1_13?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-13', 'OPPO A6 5G Smartphone 4+128GB Blue with No Cost EMI', 'https://www.amazon.in/OPPO-Smartphone-6-75-inch-Dimensity-Processor/dp/B0HGM5D5GX/ref=sr_1_13?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-13'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/OPPO-Smartphone-6-75-inch-Dimensity-Processor/dp/B0HGM5D5GX/ref=sr_1_13?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-13'),
                29999.0, 4.8, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('lava bold n4 pro 5g (monaco blue, 6gb ram, 128gb storage) | 50mp ai rear camera | 6000mah battery with 18w fast charge | 500k+ antutu | ip64 rated |clean android 16 | free service @ home');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'lava bold n4 pro 5g (monaco blue, 6gb ram, 128gb storage) | 50mp ai rear camera | 6000mah battery with 18w fast charge | 500k+ antutu | ip64 rated |clean android 16 | free service @ home'),
                'amazon', 'https://www.amazon.in/Lava-Storage-6000mAh-Battery-Android/dp/B0HHFBKKM6/ref=sr_1_14?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-14', 'Lava Bold N4 Pro 5G (Monaco Blue, 6GB RAM, 128GB Storage) | 50MP AI Rear Camera | 6000mAh Battery with 18W Fast Charge | 500K+ Antutu | IP64 Rated |Clean Android 16 | Free Service @ Home', 'https://www.amazon.in/Lava-Storage-6000mAh-Battery-Android/dp/B0HHFBKKM6/ref=sr_1_14?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-14'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Lava-Storage-6000mAh-Battery-Android/dp/B0HHFBKKM6/ref=sr_1_14?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-14'),
                14999.0, 3.9, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('oneplus n6 lite 4g | 4gb+64gb | neo green | massive 7000mah long-lasting battery | 120hz ultra smooth display | 36 months fast & smooth | military-grade durability');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'oneplus n6 lite 4g | 4gb+64gb | neo green | massive 7000mah long-lasting battery | 120hz ultra smooth display | 36 months fast & smooth | military-grade durability'),
                'amazon', 'https://www.amazon.in/OnePlus-Massive-Long-Lasting-Military-Grade-Durability/dp/B0HBPQJN54/ref=sr_1_15?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-15', 'OnePlus N6 Lite 4G | 4GB+64GB | Neo Green | Massive 7000mAh Long-Lasting Battery | 120Hz Ultra Smooth Display | 36 Months Fast & Smooth | Military-Grade Durability', 'https://www.amazon.in/OnePlus-Massive-Long-Lasting-Military-Grade-Durability/dp/B0HBPQJN54/ref=sr_1_15?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-15'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/OnePlus-Massive-Long-Lasting-Military-Grade-Durability/dp/B0HBPQJN54/ref=sr_1_15?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-15'),
                15497.0, 3.6, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('realme p4 lite (beach gold, 4gb, 64gb) | 13mp camera | 6.74" 90hz display | t7250 processor | 6300mah battery | 15w charging');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'realme p4 lite (beach gold, 4gb, 64gb) | 13mp camera | 6.74" 90hz display | t7250 processor | 6300mah battery | 15w charging'),
                'amazon', 'https://www.amazon.in/realme-Lite-Smartphone-Storage-Beach/dp/B0GRBH8916/ref=sr_1_16?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-16', 'realme P4 Lite (Beach Gold, 4GB, 64GB) | 13MP Camera | 6.74" 90Hz Display | T7250 Processor | 6300mAh Battery | 15W Charging', 'https://www.amazon.in/realme-Lite-Smartphone-Storage-Beach/dp/B0GRBH8916/ref=sr_1_16?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-16'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/realme-Lite-Smartphone-Storage-Beach/dp/B0GRBH8916/ref=sr_1_16?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-16'),
                12790.0, 4.0, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('vivo t5x 5g smartphone (flame red, 8gb ram, 256gb storage) | mediatek dimensity 7400-turbo processor | 6.76-inch fhd+ 120hz display | 50mp + 2mp rear camera | 32mp front camera | 44w fast charging');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'vivo t5x 5g smartphone (flame red, 8gb ram, 256gb storage) | mediatek dimensity 7400-turbo processor | 6.76-inch fhd+ 120hz display | 50mp + 2mp rear camera | 32mp front camera | 44w fast charging'),
                'amazon', 'https://www.amazon.in/vivo-Smartphone-Dimensity-7400-Turbo-Processor/dp/B0HV3WR52M/ref=sr_1_17?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-17', 'vivo T5x 5G Smartphone (Flame Red, 8GB RAM, 256GB Storage) | MediaTek Dimensity 7400-Turbo Processor | 6.76-inch FHD+ 120Hz Display | 50MP + 2MP Rear Camera | 32MP Front Camera | 44W Fast Charging', 'https://www.amazon.in/vivo-Smartphone-Dimensity-7400-Turbo-Processor/dp/B0HV3WR52M/ref=sr_1_17?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-17'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/vivo-Smartphone-Dimensity-7400-Turbo-Processor/dp/B0HV3WR52M/ref=sr_1_17?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-17'),
                36499.0, 4.6, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('ai+ pulse 2, 4g, 6.745 inch hd+ display, 4gb ram, 64gb storage, android 16, unisoc t7250 octa core, 50mp camera, 6000mah battery (green)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'ai+ pulse 2, 4g, 6.745 inch hd+ display, 4gb ram, 64gb storage, android 16, unisoc t7250 octa core, 50mp camera, 6000mah battery (green)'),
                'amazon', 'https://www.amazon.in/AI-Display-Storage-Android-6000mAh/dp/B0GZWKX76J/ref=sr_1_18?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-18', 'AI+ Pulse 2, 4G, 6.745 inch HD+ Display, 4GB RAM, 64GB Storage, Android 16, Unisoc T7250 Octa Core, 50MP Camera, 6000mAh Battery (Green)', 'https://www.amazon.in/AI-Display-Storage-Android-6000mAh/dp/B0GZWKX76J/ref=sr_1_18?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-18'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/AI-Display-Storage-Android-6000mAh/dp/B0GZWKX76J/ref=sr_1_18?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-18'),
                10008.0, 3.9, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('poco c85x 5g smartphone, emerald green, 4gb ram, 64gb storage');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'poco c85x 5g smartphone, emerald green, 4gb ram, 64gb storage'),
                'amazon', 'https://www.amazon.in/Poco-Smartphone-Emerald-Green-Storage/dp/B0GVZ3MP99/ref=sr_1_19?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-19', 'POCO C85X 5G Smartphone, Emerald Green, 4GB RAM, 64GB Storage', 'https://www.amazon.in/Poco-Smartphone-Emerald-Green-Storage/dp/B0GVZ3MP99/ref=sr_1_19?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-19'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Poco-Smartphone-Emerald-Green-Storage/dp/B0GVZ3MP99/ref=sr_1_19?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-19'),
                13849.0, 3.7, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('lava bold n4 lite (empire gold, 3gb ram, 32gb storage) | 6.56" qhd display | 8mp rear camera | 5000 mah battery | free service @ home | fingerprint reader | charger & phone-cover in box');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'lava bold n4 lite (empire gold, 3gb ram, 32gb storage) | 6.56" qhd display | 8mp rear camera | 5000 mah battery | free service @ home | fingerprint reader | charger & phone-cover in box'),
                'amazon', 'https://www.amazon.in/Lava-Storage-Display-Fingerprint-Phone-Cover/dp/B0HDPDGKJ4/ref=sr_1_20?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-20', 'Lava Bold N4 Lite (Empire Gold, 3GB RAM, 32GB Storage) | 6.56" qHD Display | 8MP Rear Camera | 5000 mAh Battery | Free Service @ Home | Fingerprint Reader | Charger & Phone-Cover in Box', 'https://www.amazon.in/Lava-Storage-Display-Fingerprint-Phone-Cover/dp/B0HDPDGKJ4/ref=sr_1_20?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-20'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Lava-Storage-Display-Fingerprint-Phone-Cover/dp/B0HDPDGKJ4/ref=sr_1_20?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-20'),
                8299.0, 3.7, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('oneplus n6x | 6gb+128gb | ice blue | 7000mah battery | power for days | smooth 120hz display | largest 5300mm2 cooling system | military-grade durability');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'oneplus n6x | 6gb+128gb | ice blue | 7000mah battery | power for days | smooth 120hz display | largest 5300mm2 cooling system | military-grade durability'),
                'amazon', 'https://www.amazon.in/OnePlus-7000mAh-Battery-Military-Grade-Durability/dp/B0HJW1DW98/ref=sr_1_21?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-21', 'OnePlus N6x | 6GB+128GB | Ice Blue | 7000mAh Battery | Power for Days | Smooth 120Hz Display | Largest 5300mm2 Cooling System | Military-Grade Durability', 'https://www.amazon.in/OnePlus-7000mAh-Battery-Military-Grade-Durability/dp/B0HJW1DW98/ref=sr_1_21?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-21'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/OnePlus-7000mAh-Battery-Military-Grade-Durability/dp/B0HJW1DW98/ref=sr_1_21?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-21'),
                21997.0, 4.0, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('motorola moto g37 power 5g, pantone nautical blue, 4gb ram, 64gb');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'motorola moto g37 power 5g, pantone nautical blue, 4gb ram, 64gb'),
                'amazon', 'https://www.amazon.in/Motorola-Nautical-6-67-inch-MediaTek-Dimensity/dp/B0H8YMJJ8Y/ref=sr_1_22?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-22', 'Motorola Moto g37 Power 5G, Pantone Nautical Blue, 4GB RAM, 64GB', 'https://www.amazon.in/Motorola-Nautical-6-67-inch-MediaTek-Dimensity/dp/B0H8YMJJ8Y/ref=sr_1_22?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-22'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Motorola-Nautical-6-67-inch-MediaTek-Dimensity/dp/B0H8YMJJ8Y/ref=sr_1_22?dib=eyJ2IjoiMSJ9.lBA6pP_bGK5SOJLe2YCCr0pZYtcr9m4MPjgE8wxVYGN7rWSVNsBc48ay2vmUbR6n5bVriL9rwqSC775XKQHUAl3nk4m95H6PRP6NldqFlXbas2BKMapuQTqhjvpn5sOs-WVJYQXw-72fXdiu4LKTX7NDUpq95a5tT_1Yh41ytyThTGQhv6d7-YRVxVH5453xsNM7War44jM8WjStujDKIvjAP7dSh2-s5gUwhnSHV-o.hFsaxD4YFUHKveHoXB-xpj_h5fhJA87jXiMbZdW9RoM&dib_tag=se&keywords=mobile&qid=1797872750&sr=8-22'),
                14999.0, 4.1, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia 105 classic single sim keypad phone, without charger');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia 105 classic single sim keypad phone, without charger'),
                'flipkart', 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-without-charger/p/itmfdb404ec1d0f4', 'Nokia 105 Classic Single Sim Keypad Phone, Without Charger', 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-without-charger/p/itmfdb404ec1d0f4'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-without-charger/p/itmfdb404ec1d0f4'),
                1009.0, 4.5, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('jmax super 2');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'jmax super 2'),
                'flipkart', 'https://www.flipkart.com/jmax-super-2/p/itm64d955f363563', 'Jmax Super 2', 'https://www.flipkart.com/jmax-super-2/p/itm64d955f363563'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/jmax-super-2/p/itm64d955f363563'),
                599.0, 3.8, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('ai+ pulse 2 (purple, 128 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'ai+ pulse 2 (purple, 128 gb)'),
                'flipkart', 'https://www.flipkart.com/ai-pulse-2-purple-128-gb/p/itm2ad4f79fbaa1d', 'Ai+ Pulse 2 (Purple, 128 GB)', 'https://www.flipkart.com/ai-pulse-2-purple-128-gb/p/itm2ad4f79fbaa1d'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/ai-pulse-2-purple-128-gb/p/itm2ad4f79fbaa1d'),
                9999.0, 3.7, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('samsung galaxy f07 (green, 64 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'samsung galaxy f07 (green, 64 gb)'),
                'flipkart', 'https://www.flipkart.com/samsung-galaxy-f07-green-64-gb/p/itm351e5b1fba4c1', 'Samsung Galaxy F07 (Green, 64 GB)', 'https://www.flipkart.com/samsung-galaxy-f07-green-64-gb/p/itm351e5b1fba4c1'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/samsung-galaxy-f07-green-64-gb/p/itm351e5b1fba4c1'),
                11999.0, 4.2, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia all-new 105 single sim keypad phone with built-in upi payments');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia all-new 105 single sim keypad phone with built-in upi payments'),
                'flipkart', 'https://www.flipkart.com/nokia-all-new-105-single-sim-keypad-phone-built-in-upi-payments/p/itm409e24014f9d2', 'Nokia All-New 105 Single Sim Keypad Phone with Built-in UPI Payments', 'https://www.flipkart.com/nokia-all-new-105-single-sim-keypad-phone-built-in-upi-payments/p/itm409e24014f9d2'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-all-new-105-single-sim-keypad-phone-built-in-upi-payments/p/itm409e24014f9d2'),
                1309.0, 3.8, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('ai+ nova 2 5g (purple, 64 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'ai+ nova 2 5g (purple, 64 gb)'),
                'flipkart', 'https://www.flipkart.com/ai-nova-2-5g-purple-64-gb/p/itm07c0f38f44c5c', 'Ai+ Nova 2 5G (Purple, 64 GB)', 'https://www.flipkart.com/ai-nova-2-5g-purple-64-gb/p/itm07c0f38f44c5c'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/ai-nova-2-5g-purple-64-gb/p/itm07c0f38f44c5c'),
                11999.0, 4.2, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia all-new 105 single sim keypad phone with built-in upi payments');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia all-new 105 single sim keypad phone with built-in upi payments'),
                'flipkart', 'https://www.flipkart.com/nokia-all-new-105-single-sim-keypad-phone-built-in-upi-payments/p/itme2299749c4a1c', 'Nokia All-New 105 Single Sim Keypad Phone with Built-in UPI Payments', 'https://www.flipkart.com/nokia-all-new-105-single-sim-keypad-phone-built-in-upi-payments/p/itme2299749c4a1c'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-all-new-105-single-sim-keypad-phone-built-in-upi-payments/p/itme2299749c4a1c'),
                1309.0, 3.8, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia 105 classic single sim keypad phone, without charger');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia 105 classic single sim keypad phone, without charger'),
                'flipkart', 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-without-charger/p/itm06714e3ead46b', 'Nokia 105 Classic Single Sim Keypad Phone, Without Charger', 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-without-charger/p/itm06714e3ead46b'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-without-charger/p/itm06714e3ead46b'),
                1009.0, 4.5, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia 130 music dual sim with music player, dedicated music buttons');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia 130 music dual sim with music player, dedicated music buttons'),
                'flipkart', 'https://www.flipkart.com/nokia-130-music-dual-sim-player-dedicated-buttons/p/itm221dea7e0ca49', 'Nokia 130 Music Dual Sim with Music Player, Dedicated Music Buttons', 'https://www.flipkart.com/nokia-130-music-dual-sim-player-dedicated-buttons/p/itm221dea7e0ca49'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-130-music-dual-sim-player-dedicated-buttons/p/itm221dea7e0ca49'),
                1979.0, 2.4, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('realme p4 lite (sea blue, 64 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'realme p4 lite (sea blue, 64 gb)'),
                'flipkart', 'https://www.flipkart.com/realme-p4-lite-sea-blue-64-gb/p/itm029fbc88fdc91', 'realme P4 Lite (Sea Blue, 64 GB)', 'https://www.flipkart.com/realme-p4-lite-sea-blue-64-gb/p/itm029fbc88fdc91'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/realme-p4-lite-sea-blue-64-gb/p/itm029fbc88fdc91'),
                11399.0, 3.9, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia 105 single sim, keypad mobile phone with wireless fm radio');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia 105 single sim, keypad mobile phone with wireless fm radio'),
                'flipkart', 'https://www.flipkart.com/nokia-105-single-sim-keypad-mobile-phone-wireless-fm-radio/p/itmdbabbafd502bd', 'Nokia 105 Single SIM, Keypad Mobile Phone with Wireless FM Radio', 'https://www.flipkart.com/nokia-105-single-sim-keypad-mobile-phone-wireless-fm-radio/p/itmdbabbafd502bd'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-105-single-sim-keypad-mobile-phone-wireless-fm-radio/p/itmdbabbafd502bd'),
                1229.0, 4.5, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia 105 classic single sim keypad phone, charger in-box');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia 105 classic single sim keypad phone, charger in-box'),
                'flipkart', 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-charger-in-box/p/itmf480228dab37a', 'Nokia 105 Classic Single Sim Keypad Phone, Charger in-Box', 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-charger-in-box/p/itmf480228dab37a'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-105-classic-single-sim-keypad-phone-charger-in-box/p/itmf480228dab37a'),
                1249.0, 3.7, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('ai+ nova 2 5g (blue, 64 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'ai+ nova 2 5g (blue, 64 gb)'),
                'flipkart', 'https://www.flipkart.com/ai-nova-2-5g-blue-64-gb/p/itm20a7387042b2c', 'Ai+ Nova 2 5G (Blue, 64 GB)', 'https://www.flipkart.com/ai-nova-2-5g-blue-64-gb/p/itm20a7387042b2c'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/ai-nova-2-5g-blue-64-gb/p/itm20a7387042b2c'),
                11999.0, 4.2, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('ai+ pulse 2 (blue, 128 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'ai+ pulse 2 (blue, 128 gb)'),
                'flipkart', 'https://www.flipkart.com/ai-pulse-2-blue-128-gb/p/itm982c299d0417e', 'Ai+ Pulse 2 (Blue, 128 GB)', 'https://www.flipkart.com/ai-pulse-2-blue-128-gb/p/itm982c299d0417e'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/ai-pulse-2-blue-128-gb/p/itm982c299d0417e'),
                9299.0, 4.1, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia 105 classic dual sim keypad phone, charger in-box');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia 105 classic dual sim keypad phone, charger in-box'),
                'flipkart', 'https://www.flipkart.com/nokia-105-classic-dual-sim-keypad-phone-charger-in-box/p/itmb4e00c33fd28e', 'Nokia 105 Classic Dual Sim Keypad Phone, Charger in-Box', 'https://www.flipkart.com/nokia-105-classic-dual-sim-keypad-phone-charger-in-box/p/itmb4e00c33fd28e'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-105-classic-dual-sim-keypad-phone-charger-in-box/p/itmb4e00c33fd28e'),
                1315.0, 3.2, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('realme p4x 5g (matte silver, 128 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'realme p4x 5g (matte silver, 128 gb)'),
                'flipkart', 'https://www.flipkart.com/realme-p4x-5g-matte-silver-128-gb/p/itm575b1540859e4', 'realme P4x 5G (Matte Silver, 128 GB)', 'https://www.flipkart.com/realme-p4x-5g-matte-silver-128-gb/p/itm575b1540859e4'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/realme-p4x-5g-matte-silver-128-gb/p/itm575b1540859e4'),
                23999.0, 4.3, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('lava hero shakti 2026');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'lava hero shakti 2026'),
                'flipkart', 'https://www.flipkart.com/lava-hero-shakti-2026/p/itm4538e26accb00', 'LAVA Hero Shakti 2026', 'https://www.flipkart.com/lava-hero-shakti-2026/p/itm4538e26accb00'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/lava-hero-shakti-2026/p/itm4538e26accb00'),
                989.0, 4.1, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('foneme fm2');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'foneme fm2'),
                'flipkart', 'https://www.flipkart.com/foneme-fm2/p/itm7ba35841759c4', 'FONEME FM2', 'https://www.flipkart.com/foneme-fm2/p/itm7ba35841759c4'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/foneme-fm2/p/itm7ba35841759c4'),
                699.0, 3.4, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('ai+ nova 2 neo 5g (green, 128 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'ai+ nova 2 neo 5g (green, 128 gb)'),
                'flipkart', 'https://www.flipkart.com/ai-nova-2-neo-5g-green-128-gb/p/itme652d08967489', 'Ai+ Nova 2 Neo 5G (Green, 128 GB)', 'https://www.flipkart.com/ai-nova-2-neo-5g-green-128-gb/p/itme652d08967489'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/ai-nova-2-neo-5g-green-128-gb/p/itme652d08967489'),
                12999.0, 4.2, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('boltt evo (arctic white, 64 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'boltt evo (arctic white, 64 gb)'),
                'flipkart', 'https://www.flipkart.com/boltt-evo-arctic-white-64-gb/p/itmf046d663a1fd7', 'BOLTT EVO (Arctic White, 64 GB)', 'https://www.flipkart.com/boltt-evo-arctic-white-64-gb/p/itmf046d663a1fd7'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/boltt-evo-arctic-white-64-gb/p/itmf046d663a1fd7'),
                9999.0, NULL, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('nokia 105 dual sim keypad phone with built-in upi payments');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'nokia 105 dual sim keypad phone with built-in upi payments'),
                'flipkart', 'https://www.flipkart.com/nokia-105-dual-sim-keypad-phone-built-in-upi-payments/p/itme4535202701d9', 'Nokia 105 Dual Sim Keypad Phone with Built-in UPI Payments', 'https://www.flipkart.com/nokia-105-dual-sim-keypad-phone-built-in-upi-payments/p/itme4535202701d9'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/nokia-105-dual-sim-keypad-phone-built-in-upi-payments/p/itme4535202701d9'),
                1355.0, 3.5, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('ai+ pulse 2 (purple, 64 gb)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'ai+ pulse 2 (purple, 64 gb)'),
                'flipkart', 'https://www.flipkart.com/ai-pulse-2-purple-64-gb/p/itmdc910ae2ff0c1', 'Ai+ Pulse 2 (Purple, 64 GB)', 'https://www.flipkart.com/ai-pulse-2-purple-64-gb/p/itmdc910ae2ff0c1'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/ai-pulse-2-purple-64-gb/p/itmdc910ae2ff0c1'),
                9299.0, 4.1, 'results_mobile.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad iv bluetooth mouse with 2.4 ghz wireless (dual connectivity), rechargeable, connect up to 3 devices, rgb lights, adjustable optical dpi for laptop, pc, tablet, smartphone (blue)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad iv bluetooth mouse with 2.4 ghz wireless (dual connectivity), rechargeable, connect up to 3 devices, rgb lights, adjustable optical dpi for laptop, pc, tablet, smartphone (blue)'),
                'amazon', 'amazon|portronics toad iv bluetooth mouse with 2.4 ghz wireless (dual connectivity), rechargeable, connect up to 3 devices, rgb lights, adjustable optical dpi for laptop, pc, tablet, smartphone (blue)', 'Portronics Toad IV Bluetooth Mouse with 2.4 GHz Wireless (Dual Connectivity), Rechargeable, Connect up to 3 Devices, RGB Lights, Adjustable Optical DPI for Laptop, PC, Tablet, Smartphone (Blue)', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|portronics toad iv bluetooth mouse with 2.4 ghz wireless (dual connectivity), rechargeable, connect up to 3 devices, rgb lights, adjustable optical dpi for laptop, pc, tablet, smartphone (blue)'),
                597.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad ii bluetooth mouse, with bluetooth 5.0 & 2.4 ghz dual wireless connectivity, rechargeable battery, adjustable dpi up to 1600 compatible with laptop, macbook, pc (grey)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad ii bluetooth mouse, with bluetooth 5.0 & 2.4 ghz dual wireless connectivity, rechargeable battery, adjustable dpi up to 1600 compatible with laptop, macbook, pc (grey)'),
                'amazon', 'amazon|portronics toad ii bluetooth mouse, with bluetooth 5.0 & 2.4 ghz dual wireless connectivity, rechargeable battery, adjustable dpi up to 1600 compatible with laptop, macbook, pc (grey)', 'Portronics Toad II Bluetooth Mouse, with Bluetooth 5.0 & 2.4 Ghz Dual Wireless Connectivity, Rechargeable Battery, Adjustable DPI up to 1600 Compatible with Laptop, MacBook, PC (Grey)', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|portronics toad ii bluetooth mouse, with bluetooth 5.0 & 2.4 ghz dual wireless connectivity, rechargeable battery, adjustable dpi up to 1600 compatible with laptop, macbook, pc (grey)'),
                539.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics wireless mouse, 2.4ghz, 3200 dpi, 3 buttons, comfortable & ergonomic, usb nano receiver, on/off switch, power-saving mode, works on most surfaces, for mac | laptop | computer (freego, blue)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics wireless mouse, 2.4ghz, 3200 dpi, 3 buttons, comfortable & ergonomic, usb nano receiver, on/off switch, power-saving mode, works on most surfaces, for mac | laptop | computer (freego, blue)'),
                'amazon', 'https://www.amazon.in/Zebronics-Wireless-Comfortable-Ergonomic-Power-Saving/dp/B0GHYBDYW5/ref=sr_1_3?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-3', 'Zebronics Wireless Mouse, 2.4GHz, 3200 DPI, 3 Buttons, Comfortable & Ergonomic, USB Nano Receiver, On/Off Switch, Power-Saving Mode, Works on Most Surfaces, for Mac | Laptop | Computer (Freego, Blue)', 'https://www.amazon.in/Zebronics-Wireless-Comfortable-Ergonomic-Power-Saving/dp/B0GHYBDYW5/ref=sr_1_3?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-3'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Zebronics-Wireless-Comfortable-Ergonomic-Power-Saving/dp/B0GHYBDYW5/ref=sr_1_3?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-3'),
                249.0, 3.8, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics wireless mouse, 2.4ghz, 3200 dpi, 3 buttons, comfortable & ergonomic, usb nano receiver, power-saving mode, works on most surfaces, for mac | laptop | computer (freego, black)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics wireless mouse, 2.4ghz, 3200 dpi, 3 buttons, comfortable & ergonomic, usb nano receiver, power-saving mode, works on most surfaces, for mac | laptop | computer (freego, black)'),
                'amazon', 'https://www.amazon.in/ZEBRONICS-Wireless-Comfortable-Ergonomic-Power-Saving/dp/B0FF4XBM5N/ref=sr_1_4?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-4', 'ZEBRONICS Wireless Mouse, 2.4GHz, 3200 DPI, 3 Buttons, Comfortable & Ergonomic, USB Nano Receiver, Power-Saving Mode, Works on Most Surfaces, for Mac | Laptop | Computer (Freego, Black)', 'https://www.amazon.in/ZEBRONICS-Wireless-Comfortable-Ergonomic-Power-Saving/dp/B0FF4XBM5N/ref=sr_1_4?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-4'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/ZEBRONICS-Wireless-Comfortable-Ergonomic-Power-Saving/dp/B0FF4XBM5N/ref=sr_1_4?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-4'),
                249.0, 3.8, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('amkette hush pro epic m rechargeable wireless mouse/bluetooth mouse | 3 device connectivity (2xbt&2.4g) with top mounted device switch button, silent switches, ergonomic design, upto 3200 dpi (white)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'amkette hush pro epic m rechargeable wireless mouse/bluetooth mouse | 3 device connectivity (2xbt&2.4g) with top mounted device switch button, silent switches, ergonomic design, upto 3200 dpi (white)'),
                'amazon', 'amazon|amkette hush pro epic m rechargeable wireless mouse/bluetooth mouse | 3 device connectivity (2xbt&2.4g) with top mounted device switch button, silent switches, ergonomic design, upto 3200 dpi (white)', 'Amkette Hush Pro Epic M Rechargeable Wireless Mouse/Bluetooth Mouse | 3 Device Connectivity (2xBT&2.4G) with Top Mounted Device Switch Button, Silent Switches, Ergonomic Design, Upto 3200 DPI (White)', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|amkette hush pro epic m rechargeable wireless mouse/bluetooth mouse | 3 device connectivity (2xbt&2.4g) with top mounted device switch button, silent switches, ergonomic design, upto 3200 dpi (white)'),
                699.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('dawg slay 50, 12000 dpi wireless gaming mouse, pixart 3311, 80hrs* backup, 1000hz, 65gm lightweight, 300ips, 35g acceleration, 6 buttons, 20m switch, rgb charging dock, tri-model (black)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'dawg slay 50, 12000 dpi wireless gaming mouse, pixart 3311, 80hrs* backup, 1000hz, 65gm lightweight, 300ips, 35g acceleration, 6 buttons, 20m switch, rgb charging dock, tri-model (black)'),
                'amazon', 'amazon|dawg slay 50, 12000 dpi wireless gaming mouse, pixart 3311, 80hrs* backup, 1000hz, 65gm lightweight, 300ips, 35g acceleration, 6 buttons, 20m switch, rgb charging dock, tri-model (black)', 'daWg Slay 50, 12000 DPI Wireless Gaming Mouse, PixArt 3311, 80Hrs* Backup, 1000Hz, 65gm Lightweight, 300IPS, 35G Acceleration, 6 Buttons, 20M Switch, RGB Charging Dock, Tri-Model (Black)', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|dawg slay 50, 12000 dpi wireless gaming mouse, pixart 3311, 80hrs* backup, 1000hz, 65gm lightweight, 300ips, 35g acceleration, 6 buttons, 20m switch, rgb charging dock, tri-model (black)'),
                1799.0, 4.5, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics zeb-jaguar wireless mouse, 2.4ghz with usb nano receiver, high precision optical tracking, 4 buttons, plug & play, ambidextrous, for pc/mac/laptop (black+grey)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics zeb-jaguar wireless mouse, 2.4ghz with usb nano receiver, high precision optical tracking, 4 buttons, plug & play, ambidextrous, for pc/mac/laptop (black+grey)'),
                'amazon', 'https://www.amazon.in/Zebronics-Zeb-Jaguar-Wireless-Precision-Ambidextrous/dp/B098JYT4SY/ref=sr_1_7?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-7', 'ZEBRONICS Zeb-Jaguar Wireless Mouse, 2.4GHz with USB Nano Receiver, High Precision Optical Tracking, 4 Buttons, Plug & Play, Ambidextrous, for PC/Mac/Laptop (Black+Grey)', 'https://www.amazon.in/Zebronics-Zeb-Jaguar-Wireless-Precision-Ambidextrous/dp/B098JYT4SY/ref=sr_1_7?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-7'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Zebronics-Zeb-Jaguar-Wireless-Precision-Ambidextrous/dp/B098JYT4SY/ref=sr_1_7?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-7'),
                288.0, 3.9, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics dash pro 2.4ghz wireless mouse, upto 1600 dpi, 3 level dpi, high precision, power saving mode, comfortable & lightweight, for mac | laptop | computer (black)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics dash pro 2.4ghz wireless mouse, upto 1600 dpi, 3 level dpi, high precision, power saving mode, comfortable & lightweight, for mac | laptop | computer (black)'),
                'amazon', 'https://www.amazon.in/ZEBRONICS-Pro-Precision-Comfortable-Lightweight/dp/B0DDTL9PB6/ref=sr_1_8?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-8', 'ZEBRONICS Dash Pro 2.4GHz Wireless Mouse, Upto 1600 DPI, 3 Level DPI, High Precision, Power Saving Mode, Comfortable & Lightweight, for Mac | Laptop | Computer (Black)', 'https://www.amazon.in/ZEBRONICS-Pro-Precision-Comfortable-Lightweight/dp/B0DDTL9PB6/ref=sr_1_8?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-8'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/ZEBRONICS-Pro-Precision-Comfortable-Lightweight/dp/B0DDTL9PB6/ref=sr_1_8?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-8'),
                269.0, 3.7, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('lenovo 130 wireless compact mouse, 1k dpi optical sensor, 2.4ghz wireless nanousb, 10m range, 3button(left,right,scroll) upto 3m left/right clicks, 10 month battery, ambidextrous, ergonomic gy51c12380');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'lenovo 130 wireless compact mouse, 1k dpi optical sensor, 2.4ghz wireless nanousb, 10m range, 3button(left,right,scroll) upto 3m left/right clicks, 10 month battery, ambidextrous, ergonomic gy51c12380'),
                'amazon', 'amazon|lenovo 130 wireless compact mouse, 1k dpi optical sensor, 2.4ghz wireless nanousb, 10m range, 3button(left,right,scroll) upto 3m left/right clicks, 10 month battery, ambidextrous, ergonomic gy51c12380', 'Lenovo 130 Wireless Compact Mouse, 1K DPI Optical sensor, 2.4GHz Wireless NanoUSB, 10m range, 3button(left,right,scroll) upto 3M left/right clicks, 10 month battery, Ambidextrous, Ergonomic GY51C12380', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|lenovo 130 wireless compact mouse, 1k dpi optical sensor, 2.4ghz wireless nanousb, 10m range, 3button(left,right,scroll) upto 3m left/right clicks, 10 month battery, ambidextrous, ergonomic gy51c12380'),
                549.0, 4.3, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('offbeat dash 2.4ghz wireless + bluetooth 5.1 +5.0 mouse, multi-device tripel mode type c rechargeable silent click buttons wireless bluetooth mouse 3 adjustable dpi, works on 3 devices (silver)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'offbeat dash 2.4ghz wireless + bluetooth 5.1 +5.0 mouse, multi-device tripel mode type c rechargeable silent click buttons wireless bluetooth mouse 3 adjustable dpi, works on 3 devices (silver)'),
                'amazon', 'amazon|offbeat dash 2.4ghz wireless + bluetooth 5.1 +5.0 mouse, multi-device tripel mode type c rechargeable silent click buttons wireless bluetooth mouse 3 adjustable dpi, works on 3 devices (silver)', 'Offbeat Dash 2.4GHz Wireless + Bluetooth 5.1 +5.0 Mouse, Multi-Device Tripel Mode Type C Rechargeable Silent Click Buttons Wireless Bluetooth Mouse 3 Adjustable DPI, Works on 3 Devices (Silver)', NULL
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'amazon|offbeat dash 2.4ghz wireless + bluetooth 5.1 +5.0 mouse, multi-device tripel mode type c rechargeable silent click buttons wireless bluetooth mouse 3 adjustable dpi, works on 3 devices (silver)'),
                905.0, 4.4, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad one bluetooth mouse with 2.4 ghz & bt 5.3 dual wireless, 6 buttons, rechargeable, rgb lights, connect 3 devices, ergonomic design for laptop, smartphone, tablet (black)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad one bluetooth mouse with 2.4 ghz & bt 5.3 dual wireless, 6 buttons, rechargeable, rgb lights, connect 3 devices, ergonomic design for laptop, smartphone, tablet (black)'),
                'amazon', 'https://www.amazon.in/Portronics-Wireless-Bluetooth-Connectivity-Rechargeable/dp/B0BG8LZNYL/ref=sr_1_11?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-11', 'Portronics Toad One Bluetooth Mouse with 2.4 GHz & BT 5.3 Dual Wireless, 6 Buttons, Rechargeable, RGB Lights, Connect 3 Devices, Ergonomic Design for Laptop, Smartphone, Tablet (Black)', 'https://www.amazon.in/Portronics-Wireless-Bluetooth-Connectivity-Rechargeable/dp/B0BG8LZNYL/ref=sr_1_11?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-11'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Portronics-Wireless-Bluetooth-Connectivity-Rechargeable/dp/B0BG8LZNYL/ref=sr_1_11?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-11'),
                459.0, 4.3, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('hp m190 wireless mouse (ab3c6aa)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'hp m190 wireless mouse (ab3c6aa)'),
                'amazon', 'https://www.amazon.in/HP-M190-Wireless-Mouse-AB3C6AA/dp/B0DXNTYWHV/ref=sr_1_12?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-12', 'HP M190 Wireless Mouse (AB3C6AA)', 'https://www.amazon.in/HP-M190-Wireless-Mouse-AB3C6AA/dp/B0DXNTYWHV/ref=sr_1_12?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-12'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/HP-M190-Wireless-Mouse-AB3C6AA/dp/B0DXNTYWHV/ref=sr_1_12?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-12'),
                439.0, 3.9, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics blanc slim wireless mouse with rechargeable battery, bt + 2.4ghz, 4 buttons, 800/1200/1600 dpi, silent operation, multicolor led lights');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics blanc slim wireless mouse with rechargeable battery, bt + 2.4ghz, 4 buttons, 800/1200/1600 dpi, silent operation, multicolor led lights'),
                'amazon', 'https://www.amazon.in/ZEBRONICS-Launched-Rechargeable-Operation-Multicolor/dp/B0CQRNWJM2/ref=sr_1_13?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-13', 'ZEBRONICS Blanc Slim Wireless Mouse with Rechargeable Battery, BT + 2.4GHz, 4 Buttons, 800/1200/1600 DPI, Silent Operation, Multicolor LED Lights', 'https://www.amazon.in/ZEBRONICS-Launched-Rechargeable-Operation-Multicolor/dp/B0CQRNWJM2/ref=sr_1_13?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-13'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/ZEBRONICS-Launched-Rechargeable-Operation-Multicolor/dp/B0CQRNWJM2/ref=sr_1_13?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-13'),
                429.0, 4.0, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('logitech m186 wireless mouse, 2.4ghz with usb mini receiver, 3 years battery life, 1000 dpi optical tracking, ambidextrous, compatible with pc, mac, laptop');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'logitech m186 wireless mouse, 2.4ghz with usb mini receiver, 3 years battery life, 1000 dpi optical tracking, ambidextrous, compatible with pc, mac, laptop'),
                'amazon', 'https://www.amazon.in/Logitech-Wireless-Receiver-Ambidextrous-Compatible/dp/B0D18192T2/ref=sr_1_14?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-14', 'Logitech M186 Wireless Mouse, 2.4GHz with USB Mini Receiver, 3 Years Battery Life, 1000 DPI Optical Tracking, Ambidextrous, Compatible with PC, Mac, Laptop', 'https://www.amazon.in/Logitech-Wireless-Receiver-Ambidextrous-Compatible/dp/B0D18192T2/ref=sr_1_14?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-14'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Logitech-Wireless-Receiver-Ambidextrous-Compatible/dp/B0D18192T2/ref=sr_1_14?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-14'),
                545.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('hp m290 wireless mouse (ab3c7aa)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'hp m290 wireless mouse (ab3c7aa)'),
                'amazon', 'https://www.amazon.in/HP-M290-Wireless-Mouse-AB3C7AA/dp/B0DXNY14GL/ref=sr_1_15?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-15', 'HP M290 Wireless Mouse (AB3C7AA)', 'https://www.amazon.in/HP-M290-Wireless-Mouse-AB3C7AA/dp/B0DXNY14GL/ref=sr_1_15?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-15'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/HP-M290-Wireless-Mouse-AB3C7AA/dp/B0DXNY14GL/ref=sr_1_15?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-15'),
                445.0, 3.8, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics wireless mouse, dual mode 2.4ghz + bt, up to 1600 dpi, usb nano receiver, lightweight design, multicolor led lights, rechargeable battery (blanc, grey)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics wireless mouse, dual mode 2.4ghz + bt, up to 1600 dpi, usb nano receiver, lightweight design, multicolor led lights, rechargeable battery (blanc, grey)'),
                'amazon', 'https://www.amazon.in/Zebronics-Wireless-Lightweight-Multicolor-Rechargeable/dp/B0GDTSH5BW/ref=sr_1_16?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-16', 'Zebronics Wireless Mouse, Dual Mode 2.4GHz + BT, Up to 1600 DPI, USB Nano Receiver, Lightweight Design, Multicolor LED Lights, Rechargeable Battery (Blanc, Grey)', 'https://www.amazon.in/Zebronics-Wireless-Lightweight-Multicolor-Rechargeable/dp/B0GDTSH5BW/ref=sr_1_16?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-16'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Zebronics-Wireless-Lightweight-Multicolor-Rechargeable/dp/B0GDTSH5BW/ref=sr_1_16?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-16'),
                411.0, 4.0, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('logitech b170 usb mouse,12-months battery life, ambidextrous, pc/mac/laptop - black');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'logitech b170 usb mouse,12-months battery life, ambidextrous, pc/mac/laptop - black'),
                'amazon', 'https://www.amazon.in/Logitech-12-Months-Battery-Ambidextrous-Laptop/dp/B01J0XWYKQ/ref=sr_1_17?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-17', 'Logitech B170 USB Mouse,12-Months Battery Life, Ambidextrous, PC/Mac/Laptop - Black', 'https://www.amazon.in/Logitech-12-Months-Battery-Ambidextrous-Laptop/dp/B01J0XWYKQ/ref=sr_1_17?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-17'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Logitech-12-Months-Battery-Ambidextrous-Laptop/dp/B01J0XWYKQ/ref=sr_1_17?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-17'),
                595.0, 4.3, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('acer bubble wireless mouse amr100 | 2.4ghz silent click | 1600 dpi | ergonomic | aa battery | win8/10/11 | compact lightweight design | color: peach');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'acer bubble wireless mouse amr100 | 2.4ghz silent click | 1600 dpi | ergonomic | aa battery | win8/10/11 | compact lightweight design | color: peach'),
                'amazon', 'https://www.amazon.in/Wireless-Ergonomic-Battery-Compact-Lightweight/dp/B0FKPXG5R8/ref=sr_1_18?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-18', 'acer Bubble Wireless Mouse AMR100 | 2.4GHz Silent Click | 1600 DPI | Ergonomic | AA Battery | Win8/10/11 | Compact Lightweight Design | Color: Peach', 'https://www.amazon.in/Wireless-Ergonomic-Battery-Compact-Lightweight/dp/B0FKPXG5R8/ref=sr_1_18?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-18'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Wireless-Ergonomic-Battery-Compact-Lightweight/dp/B0FKPXG5R8/ref=sr_1_18?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-18'),
                449.0, 4.3, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 34 wireless mouse with 2.4 ghz wireless, adjustable sensitivity, usb receiver, ergonomic design, for laptops, desktops pc, mac (white)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 34 wireless mouse with 2.4 ghz wireless, adjustable sensitivity, usb receiver, ergonomic design, for laptops, desktops pc, mac (white)'),
                'amazon', 'https://www.amazon.in/Portronics-Wireless-Adjustable-Sensitivity-Ergonomic/dp/B0DGGWCJ37/ref=sr_1_19?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-19', 'Portronics Toad 34 Wireless Mouse with 2.4 GHz Wireless, Adjustable Sensitivity, USB Receiver, Ergonomic Design, for Laptops, Desktops PC, Mac (White)', 'https://www.amazon.in/Portronics-Wireless-Adjustable-Sensitivity-Ergonomic/dp/B0DGGWCJ37/ref=sr_1_19?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-19'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Portronics-Wireless-Adjustable-Sensitivity-Ergonomic/dp/B0DGGWCJ37/ref=sr_1_19?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-19'),
                346.87, 4.0, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 27 wireless mouse, silent buttons, 2.4 ghz with usb nano dongle for pc/mac/laptop, auto power saving mode, adjustable dpi button(green)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 27 wireless mouse, silent buttons, 2.4 ghz with usb nano dongle for pc/mac/laptop, auto power saving mode, adjustable dpi button(green)'),
                'amazon', 'https://www.amazon.in/Portronics-Wireless-Silent-Buttons-Adjustable/dp/B0BQRPS4FQ/ref=sr_1_20?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-20', 'Portronics Toad 27 Wireless Mouse, Silent Buttons, 2.4 GHz with USB Nano Dongle for PC/Mac/Laptop, Auto Power Saving Mode, Adjustable DPI Button(Green)', 'https://www.amazon.in/Portronics-Wireless-Silent-Buttons-Adjustable/dp/B0BQRPS4FQ/ref=sr_1_20?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-20'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Portronics-Wireless-Silent-Buttons-Adjustable/dp/B0BQRPS4FQ/ref=sr_1_20?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-20'),
                299.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('acer flow wireless mouse | 1600 dpi optical sensor | 2.4ghz wireless with usb nano receiver | ergonomic lightweight design | smooth tracking for laptop, pc & mac – white/green');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'acer flow wireless mouse | 1600 dpi optical sensor | 2.4ghz wireless with usb nano receiver | ergonomic lightweight design | smooth tracking for laptop, pc & mac – white/green'),
                'amazon', 'https://www.amazon.in/Acer-Wireless-Frequency-Optical-Sensor/dp/B0D378LN1J/ref=sr_1_21?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-21', 'acer Flow Wireless Mouse | 1600 DPI Optical Sensor | 2.4GHz Wireless with USB Nano Receiver | Ergonomic Lightweight Design | Smooth Tracking for Laptop, PC & Mac – White/Green', 'https://www.amazon.in/Acer-Wireless-Frequency-Optical-Sensor/dp/B0D378LN1J/ref=sr_1_21?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-21'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Acer-Wireless-Frequency-Optical-Sensor/dp/B0D378LN1J/ref=sr_1_21?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-21'),
                348.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics wireless mouse, 2.4ghz, 1200 dpi, 3 buttons, high precision, comfortable & ergonomic design, lightweight, power-saving mode, usb nano receiver (dazzle 10, black)');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics wireless mouse, 2.4ghz, 1200 dpi, 3 buttons, high precision, comfortable & ergonomic design, lightweight, power-saving mode, usb nano receiver (dazzle 10, black)'),
                'amazon', 'https://www.amazon.in/Zebronics-Precision-Comfortable-Lightweight-Power-Saving/dp/B0GFF77K35/ref=sr_1_22?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-22', 'Zebronics Wireless Mouse, 2.4GHz, 1200 DPI, 3 Buttons, High Precision, Comfortable & Ergonomic Design, Lightweight, Power-Saving Mode, USB Nano Receiver (Dazzle 10, Black)', 'https://www.amazon.in/Zebronics-Precision-Comfortable-Lightweight-Power-Saving/dp/B0GFF77K35/ref=sr_1_22?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-22'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.amazon.in/Zebronics-Precision-Comfortable-Lightweight-Power-Saving/dp/B0GFF77K35/ref=sr_1_22?dib=eyJ2IjoiMSJ9.Y-PibV32ec2cHFMsffzg6fD-okYVKh5YHSnLhNCqsMuX8f0I6EOdymk-gDsRUo5E1XDn3wSzkykJ7l7khwrmwWLrZrwfxdvAiOP7ikftM2qhnqGgPpqOJMRvp45xEZrggAwYjnEOjlTBpETT4Wnc7rdKtEbNphG9kmiY_-yHEy4L_3zbW3RxjL95wn4tCiEFBrvTCL36mZfXFIvwHqBS4kcTfC1bsS14GcMEwg756WU.fQwVqH0_YGlB_T_t0E6g6TKZU7iVWVrh_FimfhuuGjo&dib_tag=se&keywords=wireless+mouse&qid=1797871806&sr=8-22'),
                249.0, 3.8, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('frontech ms-0057b ambidextrous optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'frontech ms-0057b ambidextrous optical mouse'),
                'flipkart', 'https://www.flipkart.com/frontech-ms-0057b-ambidextrous-optical-mouse/p/itm386fbd2134f00', 'Frontech MS-0057B Ambidextrous Optical Mouse', 'https://www.flipkart.com/frontech-ms-0057b-ambidextrous-optical-mouse/p/itm386fbd2134f00'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/frontech-ms-0057b-ambidextrous-optical-mouse/p/itm386fbd2134f00'),
                295.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('flipkart smartbuy tc-m500 ergonomic optical mouse with upto 1600 dpi (4-level adjustable), silent clicks, rechargeable battery, colorful breathing led light');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'flipkart smartbuy tc-m500 ergonomic optical mouse with upto 1600 dpi (4-level adjustable), silent clicks, rechargeable battery, colorful breathing led light'),
                'flipkart', 'https://www.flipkart.com/flipkart-smartbuy-tc-m500-ergonomic-optical-mouse-upto-1600-dpi-4-level-adjustable-silent-clicks-rechargeable-battery-colorful-breathing-led-light/p/itm1d606a891bdf0', 'Flipkart SmartBuy TC-M500 Ergonomic Optical Mouse with Upto 1600 DPI (4-Level Adjustable), Silent Clicks, Rechargeable Battery, Colorful Breathing LED Light', 'https://www.flipkart.com/flipkart-smartbuy-tc-m500-ergonomic-optical-mouse-upto-1600-dpi-4-level-adjustable-silent-clicks-rechargeable-battery-colorful-breathing-led-light/p/itm1d606a891bdf0'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/flipkart-smartbuy-tc-m500-ergonomic-optical-mouse-upto-1600-dpi-4-level-adjustable-silent-clicks-rechargeable-battery-colorful-breathing-led-light/p/itm1d606a891bdf0'),
                298.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics jaguar ambidextrous optical mouse high precision, 4 buttons, plug & play');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics jaguar ambidextrous optical mouse high precision, 4 buttons, plug & play'),
                'flipkart', 'https://www.flipkart.com/zebronics-jaguar-ambidextrous-optical-mouse-high-precision-4-buttons-plug-play/p/itmcde0156fb6e24', 'ZEBRONICS Jaguar Ambidextrous Optical Mouse High Precision, 4 Buttons, Plug & Play', 'https://www.flipkart.com/zebronics-jaguar-ambidextrous-optical-mouse-high-precision-4-buttons-plug-play/p/itmcde0156fb6e24'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/zebronics-jaguar-ambidextrous-optical-mouse-high-precision-4-buttons-plug-play/p/itmcde0156fb6e24'),
                255.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 23 ambidextrous optical mouse with upto 1600 dpi, 3 million click button life, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 23 ambidextrous optical mouse with upto 1600 dpi, 3 million click button life, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm5adb3e841a6f4', 'Portronics Toad 23 Ambidextrous Optical Mouse with Upto 1600 DPI, 3 Million Click Button Life, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm5adb3e841a6f4'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm5adb3e841a6f4'),
                359.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('werox wireless mouse silent click rechargeable for laptop and pc ambidextrous optical gaming mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'werox wireless mouse silent click rechargeable for laptop and pc ambidextrous optical gaming mouse'),
                'flipkart', 'https://www.flipkart.com/werox-wireless-mouse-silent-click-rechargeable-laptop-pc-ambidextrous-optical-gaming/p/itm071062460fc19', 'WEROX Wireless Mouse Silent Click Rechargeable for Laptop and PC Ambidextrous Optical  Gaming Mouse', 'https://www.flipkart.com/werox-wireless-mouse-silent-click-rechargeable-laptop-pc-ambidextrous-optical-gaming/p/itm071062460fc19'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/werox-wireless-mouse-silent-click-rechargeable-laptop-pc-ambidextrous-optical-gaming/p/itm071062460fc19'),
                486.0, NULL, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics pulse ambidextrous optical mouse with 1200 dpi, silent click switches, multi-device pairing, smart auto-sleep mode, lightweight travel design');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics pulse ambidextrous optical mouse with 1200 dpi, silent click switches, multi-device pairing, smart auto-sleep mode, lightweight travel design'),
                'flipkart', 'https://www.flipkart.com/zebronics-pulse-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-multi-device-pairing-smart-auto-sleep-mode-lightweight-travel-design/p/itm95ea8032bd846', 'ZEBRONICS Pulse Ambidextrous Optical Mouse with 1200 DPI, Silent Click Switches, Multi-Device Pairing, Smart Auto-Sleep Mode, Lightweight Travel Design', 'https://www.flipkart.com/zebronics-pulse-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-multi-device-pairing-smart-auto-sleep-mode-lightweight-travel-design/p/itm95ea8032bd846'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/zebronics-pulse-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-multi-device-pairing-smart-auto-sleep-mode-lightweight-travel-design/p/itm95ea8032bd846'),
                349.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad one ambidextrous optical mouse with upto 1600 dpi, 6 buttons, 3-device multi-pairing, type-c rechargeable battery, dynamic 7-color rgb lights');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad one ambidextrous optical mouse with upto 1600 dpi, 6 buttons, 3-device multi-pairing, type-c rechargeable battery, dynamic 7-color rgb lights'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-one-ambidextrous-optical-mouse-upto-1600-dpi-6-buttons-3-device-multi-pairing-type-c-rechargeable-battery-dynamic-7-color-rgb-lights/p/itmd0563fac24fbe', 'Portronics Toad One Ambidextrous Optical Mouse with Upto 1600 DPI, 6 Buttons, 3-Device Multi-Pairing, Type-C Rechargeable Battery, Dynamic 7-Color RGB Lights', 'https://www.flipkart.com/portronics-toad-one-ambidextrous-optical-mouse-upto-1600-dpi-6-buttons-3-device-multi-pairing-type-c-rechargeable-battery-dynamic-7-color-rgb-lights/p/itmd0563fac24fbe'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-one-ambidextrous-optical-mouse-upto-1600-dpi-6-buttons-3-device-multi-pairing-type-c-rechargeable-battery-dynamic-7-color-rgb-lights/p/itmd0563fac24fbe'),
                510.0, 4.4, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics vader pro ambidextrous optical gaming mouse with upto 2400 dpi, 6 buttons with dpi switch, dynamic rgb lights, thumb support base, auto-sleep power saving');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics vader pro ambidextrous optical gaming mouse with upto 2400 dpi, 6 buttons with dpi switch, dynamic rgb lights, thumb support base, auto-sleep power saving'),
                'flipkart', 'https://www.flipkart.com/portronics-vader-pro-ambidextrous-optical-gaming-mouse-upto-2400-dpi-6-buttons-dpi-switch-dynamic-rgb-lights-thumb-support-base-auto-sleep-power-saving/p/itme140fab579efc', 'Portronics Vader Pro Ambidextrous Optical  Gaming Mouse with Upto 2400 DPI, 6 Buttons with DPI Switch, Dynamic RGB Lights, Thumb Support Base, Auto-Sleep Power Saving', 'https://www.flipkart.com/portronics-vader-pro-ambidextrous-optical-gaming-mouse-upto-2400-dpi-6-buttons-dpi-switch-dynamic-rgb-lights-thumb-support-base-auto-sleep-power-saving/p/itme140fab579efc'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-vader-pro-ambidextrous-optical-gaming-mouse-upto-2400-dpi-6-buttons-dpi-switch-dynamic-rgb-lights-thumb-support-base-auto-sleep-power-saving/p/itme140fab579efc'),
                549.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('werox wx01 wireless mouse rechargeable lightweight gaming with tri-mode 2.4g/usb-c /bt ambidextrous optical gaming mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'werox wx01 wireless mouse rechargeable lightweight gaming with tri-mode 2.4g/usb-c /bt ambidextrous optical gaming mouse'),
                'flipkart', 'https://www.flipkart.com/werox-wx01-wireless-mouse-rechargeable-lightweight-gaming-tri-mode-2-4g-usb-c-bt-ambidextrous-optical/p/itm8499471a51259', 'WEROX WX01 Wireless Mouse Rechargeable Lightweight Gaming with Tri-Mode 2.4G/USB-C /BT Ambidextrous Optical  Gaming Mouse', 'https://www.flipkart.com/werox-wx01-wireless-mouse-rechargeable-lightweight-gaming-tri-mode-2-4g-usb-c-bt-ambidextrous-optical/p/itm8499471a51259'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/werox-wx01-wireless-mouse-rechargeable-lightweight-gaming-tri-mode-2-4g-usb-c-bt-ambidextrous-optical/p/itm8499471a51259'),
                601.0, NULL, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 34 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto-sleep power saving');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 34 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto-sleep power saving'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-34-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-sleep-power-saving/p/itm3827c6b0d5087', 'Portronics Toad 34 Ambidextrous Optical Mouse with Upto 1600 DPI, Silent Click Switches, Auto-Sleep Power Saving', 'https://www.flipkart.com/portronics-toad-34-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-sleep-power-saving/p/itm3827c6b0d5087'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-34-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-sleep-power-saving/p/itm3827c6b0d5087'),
                346.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 27 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 27 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-27-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itm9170897fdd794', 'Portronics Toad 27 Ambidextrous Optical Mouse with Upto 1600 DPI, Silent Click Switches, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-27-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itm9170897fdd794'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-27-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itm9170897fdd794'),
                399.0, 4.3, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics zeb curve pack of 3 ambidextrous optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics zeb curve pack of 3 ambidextrous optical mouse'),
                'flipkart', 'https://www.flipkart.com/zebronics-zeb-curve-pack-3-ambidextrous-optical-mouse/p/itm00f6facbbd46f', 'ZEBRONICS Zeb Curve Pack of 3 Ambidextrous Optical Mouse', 'https://www.flipkart.com/zebronics-zeb-curve-pack-3-ambidextrous-optical-mouse/p/itm00f6facbbd46f'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/zebronics-zeb-curve-pack-3-ambidextrous-optical-mouse/p/itm00f6facbbd46f'),
                1472.0, NULL, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 13 ambidextrous optical mouse with upto 1200 dpi, 3 million click button life, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 13 ambidextrous optical mouse with upto 1200 dpi, 3 million click button life, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-13-ambidextrous-optical-mouse-upto-1200-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm540d626cfb0c8', 'Portronics Toad 13 Ambidextrous Optical Mouse with Upto 1200 DPI, 3 Million Click Button Life, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-13-ambidextrous-optical-mouse-upto-1200-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm540d626cfb0c8'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-13-ambidextrous-optical-mouse-upto-1200-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm540d626cfb0c8'),
                339.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('logitech b175 ambidextrous optical mouse with 1000 dpi, smart auto-sleep mode, up to 12 months battery life');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'logitech b175 ambidextrous optical mouse with 1000 dpi, smart auto-sleep mode, up to 12 months battery life'),
                'flipkart', 'https://www.flipkart.com/logitech-b175-ambidextrous-optical-mouse-1000-dpi-smart-auto-sleep-mode-up-12-months-battery-life/p/itme779397bd19a5', 'Logitech B175 Ambidextrous Optical Mouse with 1000 DPI, Smart Auto-Sleep Mode, Up to 12 Months Battery Life', 'https://www.flipkart.com/logitech-b175-ambidextrous-optical-mouse-1000-dpi-smart-auto-sleep-mode-up-12-months-battery-life/p/itme779397bd19a5'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/logitech-b175-ambidextrous-optical-mouse-1000-dpi-smart-auto-sleep-mode-up-12-months-battery-life/p/itme779397bd19a5'),
                505.0, 4.4, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('frontech rechargeable wireless mouse, red led backlight, 1600 dpi type-c fast charging, ergonomic optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'frontech rechargeable wireless mouse, red led backlight, 1600 dpi type-c fast charging, ergonomic optical mouse'),
                'flipkart', 'https://www.flipkart.com/frontech-rechargeable-wireless-mouse-red-led-backlight-1600-dpi-type-c-fast-charging-ergonomic-optical-mouse/p/itm8c0eccfb6266a', 'Frontech Rechargeable Wireless Mouse, Red LED Backlight, 1600 DPI Type-C Fast Charging, Ergonomic Optical Mouse', 'https://www.flipkart.com/frontech-rechargeable-wireless-mouse-red-led-backlight-1600-dpi-type-c-fast-charging-ergonomic-optical-mouse/p/itm8c0eccfb6266a'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/frontech-rechargeable-wireless-mouse-red-led-backlight-1600-dpi-type-c-fast-charging-ergonomic-optical-mouse/p/itm8c0eccfb6266a'),
                295.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 23 ambidextrous optical mouse with upto 1600 dpi, 3 million click button life, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 23 ambidextrous optical mouse with upto 1600 dpi, 3 million click button life, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itmb20804afe57ec', 'Portronics Toad 23 Ambidextrous Optical Mouse with Upto 1600 DPI, 3 Million Click Button Life, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itmb20804afe57ec'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itmb20804afe57ec'),
                329.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 13 ambidextrous optical mouse with 1200 dpi, 3 million click button life, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 13 ambidextrous optical mouse with 1200 dpi, 3 million click button life, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-13-ambidextrous-optical-mouse-1200-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm3597f69e0c329', 'Portronics Toad 13 Ambidextrous Optical Mouse with 1200 DPI, 3 Million Click Button Life, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-13-ambidextrous-optical-mouse-1200-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm3597f69e0c329'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-13-ambidextrous-optical-mouse-1200-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm3597f69e0c329'),
                339.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('werox best mouse lightweight wireless gaming with tri-mode 2.4g/usb-c wired/bt ambidextrous optical gaming mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'werox best mouse lightweight wireless gaming with tri-mode 2.4g/usb-c wired/bt ambidextrous optical gaming mouse'),
                'flipkart', 'https://www.flipkart.com/werox-best-mouse-lightweight-wireless-gaming-tri-mode-2-4g-usb-c-wired-bt-ambidextrous-optical/p/itm58991ec7f9719', 'WEROX BEST Mouse Lightweight Wireless Gaming with Tri-Mode 2.4G/USB-C Wired/BT Ambidextrous Optical  Gaming Mouse', 'https://www.flipkart.com/werox-best-mouse-lightweight-wireless-gaming-tri-mode-2-4g-usb-c-wired-bt-ambidextrous-optical/p/itm58991ec7f9719'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/werox-best-mouse-lightweight-wireless-gaming-tri-mode-2-4g-usb-c-wired-bt-ambidextrous-optical/p/itm58991ec7f9719'),
                486.0, NULL, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics zeb-freego pro (blue) ambidextrous optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics zeb-freego pro (blue) ambidextrous optical mouse'),
                'flipkart', 'https://www.flipkart.com/zebronics-zeb-freego-pro-blue-ambidextrous-optical-mouse/p/itm55adac5590fe8', 'ZEBRONICS Zeb-FreeGo Pro (Blue) Ambidextrous Optical Mouse', 'https://www.flipkart.com/zebronics-zeb-freego-pro-blue-ambidextrous-optical-mouse/p/itm55adac5590fe8'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/zebronics-zeb-freego-pro-blue-ambidextrous-optical-mouse/p/itm55adac5590fe8'),
                279.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('evm classy ambidextrous optical mouse 3600 dpi 6-button rgb led');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'evm classy ambidextrous optical mouse 3600 dpi 6-button rgb led'),
                'flipkart', 'https://www.flipkart.com/evm-classy-ambidextrous-optical-mouse-3600-dpi-6-button-rgb-led/p/itmbdcac8f6f77d0', 'EVM Classy Ambidextrous Optical Mouse 3600 DPI 6-Button RGB LED', 'https://www.flipkart.com/evm-classy-ambidextrous-optical-mouse-3600-dpi-6-button-rgb-led/p/itmbdcac8f6f77d0'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/evm-classy-ambidextrous-optical-mouse-3600-dpi-6-button-rgb-led/p/itmbdcac8f6f77d0'),
                199.0, NULL, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad one ambidextrous optical mouse with upto 1600 dpi, 6 buttons, 3-device multi-pairing, type-c rechargeable battery, dynamic 7-color rgb lights');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad one ambidextrous optical mouse with upto 1600 dpi, 6 buttons, 3-device multi-pairing, type-c rechargeable battery, dynamic 7-color rgb lights'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-one-ambidextrous-optical-mouse-upto-1600-dpi-6-buttons-3-device-multi-pairing-type-c-rechargeable-battery-dynamic-7-color-rgb-lights/p/itm99135cb40a438', 'Portronics Toad One Ambidextrous Optical Mouse with Upto 1600 DPI, 6 Buttons, 3-Device Multi-Pairing, Type-C Rechargeable Battery, Dynamic 7-Color RGB Lights', 'https://www.flipkart.com/portronics-toad-one-ambidextrous-optical-mouse-upto-1600-dpi-6-buttons-3-device-multi-pairing-type-c-rechargeable-battery-dynamic-7-color-rgb-lights/p/itm99135cb40a438'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-one-ambidextrous-optical-mouse-upto-1600-dpi-6-buttons-3-device-multi-pairing-type-c-rechargeable-battery-dynamic-7-color-rgb-lights/p/itm99135cb40a438'),
                699.0, 4.4, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('werox wireless optical mouse with usb receiver, side buttons & smooth scrolling ambidextrous optical gaming mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'werox wireless optical mouse with usb receiver, side buttons & smooth scrolling ambidextrous optical gaming mouse'),
                'flipkart', 'https://www.flipkart.com/werox-wireless-optical-mouse-usb-receiver-side-buttons-smooth-scrolling-ambidextrous-gaming/p/itm8b079ef31dfb9', 'WEROX Wireless Optical Mouse with USB Receiver, Side Buttons & Smooth Scrolling Ambidextrous Optical  Gaming Mouse', 'https://www.flipkart.com/werox-wireless-optical-mouse-usb-receiver-side-buttons-smooth-scrolling-ambidextrous-gaming/p/itm8b079ef31dfb9'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/werox-wireless-optical-mouse-usb-receiver-side-buttons-smooth-scrolling-ambidextrous-gaming/p/itm8b079ef31dfb9'),
                486.0, NULL, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 23 ambidextrous optical mouse with upto 1600 dpi, 3 million click button life, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 23 ambidextrous optical mouse with upto 1600 dpi, 3 million click button life, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itmd1fc84377257d', 'Portronics Toad 23 Ambidextrous Optical Mouse with Upto 1600 DPI, 3 Million Click Button Life, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itmd1fc84377257d'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-23-ambidextrous-optical-mouse-upto-1600-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itmd1fc84377257d'),
                349.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('dell wm118 ambidextrous optical mouse with 1000 dpi, up to 12 months battery life, low battery led indicator');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'dell wm118 ambidextrous optical mouse with 1000 dpi, up to 12 months battery life, low battery led indicator'),
                'flipkart', 'https://www.flipkart.com/dell-wm118-ambidextrous-optical-mouse-1000-dpi-up-12-months-battery-life-low-led-indicator/p/itmbe8c071f8d8fc', 'DELL WM118 Ambidextrous Optical Mouse with 1000 DPI, Up to 12 Months Battery Life, Low Battery LED Indicator', 'https://www.flipkart.com/dell-wm118-ambidextrous-optical-mouse-1000-dpi-up-12-months-battery-life-low-led-indicator/p/itmbe8c071f8d8fc'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/dell-wm118-ambidextrous-optical-mouse-1000-dpi-up-12-months-battery-life-low-led-indicator/p/itmbe8c071f8d8fc'),
                803.0, 4.4, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics panther ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics panther ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving'),
                'flipkart', 'https://www.flipkart.com/zebronics-panther-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving/p/itm5d497c5e6b8a9', 'ZEBRONICS Panther Ambidextrous Optical Mouse with Upto 1600 DPI, Silent Click Switches, Auto Power Saving', 'https://www.flipkart.com/zebronics-panther-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving/p/itm5d497c5e6b8a9'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/zebronics-panther-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving/p/itm5d497c5e6b8a9'),
                299.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('acer amr100 ergonomic optical mouse bubble wireless mouse, peach');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'acer amr100 ergonomic optical mouse bubble wireless mouse, peach'),
                'flipkart', 'https://www.flipkart.com/acer-amr100-ergonomic-optical-mouse-bubble-wireless-mouse-peach/p/itm9594d25b45a02', 'Acer AMR100 Ergonomic Optical Mouse Bubble Wireless Mouse, Peach', 'https://www.flipkart.com/acer-amr100-ergonomic-optical-mouse-bubble-wireless-mouse-peach/p/itm9594d25b45a02'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/acer-amr100-ergonomic-optical-mouse-bubble-wireless-mouse-peach/p/itm9594d25b45a02'),
                449.0, 4.5, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 6 ambidextrous optical mouse with 1200 dpi, silent click switches, multi-device pairing, type-c rechargeable battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 6 ambidextrous optical mouse with 1200 dpi, silent click switches, multi-device pairing, type-c rechargeable battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-6-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-multi-device-pairing-type-c-rechargeable-battery/p/itmc863f5001bf52', 'Portronics Toad 6 Ambidextrous Optical Mouse with 1200 DPI, Silent Click Switches, Multi-Device Pairing, Type-C Rechargeable Battery', 'https://www.flipkart.com/portronics-toad-6-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-multi-device-pairing-type-c-rechargeable-battery/p/itmc863f5001bf52'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-6-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-multi-device-pairing-type-c-rechargeable-battery/p/itmc863f5001bf52'),
                609.0, 4.4, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('flipkart smartbuy lxm 108 ergonomic optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'flipkart smartbuy lxm 108 ergonomic optical mouse'),
                'flipkart', 'https://www.flipkart.com/flipkart-smartbuy-lxm-108-ergonomic-optical-mouse/p/itm1cd30341ba0d4', 'Flipkart SmartBuy LXM 108 Ergonomic Optical Mouse', 'https://www.flipkart.com/flipkart-smartbuy-lxm-108-ergonomic-optical-mouse/p/itm1cd30341ba0d4'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/flipkart-smartbuy-lxm-108-ergonomic-optical-mouse/p/itm1cd30341ba0d4'),
                264.0, 3.8, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics zeb-jaguar 200 (black) ambidextrous optical mouse with 1600 dpi, 6 buttons, silent operation, 3-level dpi switch, power-saving mode');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics zeb-jaguar 200 (black) ambidextrous optical mouse with 1600 dpi, 6 buttons, silent operation, 3-level dpi switch, power-saving mode'),
                'flipkart', 'https://www.flipkart.com/zebronics-zeb-jaguar-200-black-ambidextrous-optical-mouse-1600-dpi-6-buttons-silent-operation-3-level-dpi-switch-power-saving-mode/p/itm20823153580e9', 'ZEBRONICS ZEB-Jaguar 200 (Black) Ambidextrous Optical Mouse with 1600 DPI, 6 Buttons, Silent Operation, 3-Level DPI Switch, Power-Saving Mode', 'https://www.flipkart.com/zebronics-zeb-jaguar-200-black-ambidextrous-optical-mouse-1600-dpi-6-buttons-silent-operation-3-level-dpi-switch-power-saving-mode/p/itm20823153580e9'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/zebronics-zeb-jaguar-200-black-ambidextrous-optical-mouse-1600-dpi-6-buttons-silent-operation-3-level-dpi-switch-power-saving-mode/p/itm20823153580e9'),
                399.0, 4.5, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 7 ambidextrous optical mouse with 1200 dpi, silent click switches, 3 million click button life, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 7 ambidextrous optical mouse with 1200 dpi, silent click switches, 3 million click button life, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-7-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-3-million-button-life-auto-power-saving-runs-single-aa-battery/p/itm0e447d2a1280c', 'Portronics Toad 7 Ambidextrous Optical Mouse with 1200 DPI, Silent Click Switches, 3 Million Click Button Life, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-7-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-3-million-button-life-auto-power-saving-runs-single-aa-battery/p/itm0e447d2a1280c'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-7-ambidextrous-optical-mouse-1200-dpi-silent-click-switches-3-million-button-life-auto-power-saving-runs-single-aa-battery/p/itm0e447d2a1280c'),
                456.0, 4.4, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 33 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 33 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-33-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itmc10ff288357d8', 'Portronics Toad 33 Ambidextrous Optical Mouse with Upto 1600 DPI, Silent Click Switches, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-33-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itmc10ff288357d8'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-33-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itmc10ff288357d8'),
                249.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('zebronics zeb-glassy 20 (white) ambidextrous optical mouse with 1600 dpi, 5 buttons, silent operation, type-c rechargeable, transparent design');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'zebronics zeb-glassy 20 (white) ambidextrous optical mouse with 1600 dpi, 5 buttons, silent operation, type-c rechargeable, transparent design'),
                'flipkart', 'https://www.flipkart.com/zebronics-zeb-glassy-20-white-ambidextrous-optical-mouse-1600-dpi-5-buttons-silent-operation-type-c-rechargeable-transparent-design/p/itm494768d9dbe29', 'ZEBRONICS ZEB-Glassy 20 (White) Ambidextrous Optical Mouse with 1600 DPI, 5 Buttons, Silent Operation, Type-C Rechargeable, Transparent Design', 'https://www.flipkart.com/zebronics-zeb-glassy-20-white-ambidextrous-optical-mouse-1600-dpi-5-buttons-silent-operation-type-c-rechargeable-transparent-design/p/itm494768d9dbe29'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/zebronics-zeb-glassy-20-white-ambidextrous-optical-mouse-1600-dpi-5-buttons-silent-operation-type-c-rechargeable-transparent-design/p/itm494768d9dbe29'),
                399.0, 4.8, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 33 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 33 ambidextrous optical mouse with upto 1600 dpi, silent click switches, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-33-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itmf22821b02c38d', 'Portronics Toad 33 Ambidextrous Optical Mouse with Upto 1600 DPI, Silent Click Switches, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-33-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itmf22821b02c38d'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-33-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-auto-power-saving-runs-single-aa-battery/p/itmf22821b02c38d'),
                245.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('acer flow ambidextrous optical mouse with 1600 dpi, silent switches, smart auto-sleep mode, long battery life');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'acer flow ambidextrous optical mouse with 1600 dpi, silent switches, smart auto-sleep mode, long battery life'),
                'flipkart', 'https://www.flipkart.com/acer-flow-ambidextrous-optical-mouse-1600-dpi-silent-switches-smart-auto-sleep-mode-long-battery-life/p/itm347dc699d5680', 'Acer Flow Ambidextrous Optical Mouse with 1600 DPI, Silent Switches, Smart Auto-Sleep Mode, Long Battery Life', 'https://www.flipkart.com/acer-flow-ambidextrous-optical-mouse-1600-dpi-silent-switches-smart-auto-sleep-mode-long-battery-life/p/itm347dc699d5680'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/acer-flow-ambidextrous-optical-mouse-1600-dpi-silent-switches-smart-auto-sleep-mode-long-battery-life/p/itm347dc699d5680'),
                399.0, 4.3, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('hp m190 wireless mouse wireless ambidextrous optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'hp m190 wireless mouse wireless ambidextrous optical mouse'),
                'flipkart', 'https://www.flipkart.com/hp-m190-wireless-mouse-ambidextrous-optical/p/itm09b0ddbd418f0', 'HP M190 Wireless Mouse Wireless Ambidextrous Optical Mouse', 'https://www.flipkart.com/hp-m190-wireless-mouse-ambidextrous-optical/p/itm09b0ddbd418f0'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/hp-m190-wireless-mouse-ambidextrous-optical/p/itm09b0ddbd418f0'),
                498.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('flipkart smartbuy pureview transparent ms038b ambidextrous optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'flipkart smartbuy pureview transparent ms038b ambidextrous optical mouse'),
                'flipkart', 'https://www.flipkart.com/flipkart-smartbuy-pureview-transparent-ms038b-ambidextrous-optical-mouse/p/itm8f9083cb74c37', 'Flipkart SmartBuy Pureview Transparent MS038B Ambidextrous Optical Mouse', 'https://www.flipkart.com/flipkart-smartbuy-pureview-transparent-ms038b-ambidextrous-optical-mouse/p/itm8f9083cb74c37'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/flipkart-smartbuy-pureview-transparent-ms038b-ambidextrous-optical-mouse/p/itm8f9083cb74c37'),
                380.0, 4.3, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 8 ambidextrous optical mouse with upto 1600 dpi, silent click switches, show/hide desktop button, 3-device multi-pairing, type-c rechargeable battery, transparent body');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 8 ambidextrous optical mouse with upto 1600 dpi, silent click switches, show/hide desktop button, 3-device multi-pairing, type-c rechargeable battery, transparent body'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-8-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-show-hide-desktop-button-3-device-multi-pairing-type-c-rechargeable-battery-transparent-body/p/itm534bbac1f2af1', 'Portronics Toad 8 Ambidextrous Optical Mouse with Upto 1600 DPI, Silent Click Switches, Show/Hide Desktop Button, 3-Device Multi-Pairing, Type-C Rechargeable Battery, Transparent Body', 'https://www.flipkart.com/portronics-toad-8-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-show-hide-desktop-button-3-device-multi-pairing-type-c-rechargeable-battery-transparent-body/p/itm534bbac1f2af1'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-8-ambidextrous-optical-mouse-upto-1600-dpi-silent-click-switches-show-hide-desktop-button-3-device-multi-pairing-type-c-rechargeable-battery-transparent-body/p/itm534bbac1f2af1'),
                532.0, 4.5, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('arctic fox pro max ambidextrous optical mouse');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'arctic fox pro max ambidextrous optical mouse'),
                'flipkart', 'https://www.flipkart.com/arctic-fox-pro-max-ambidextrous-optical-mouse/p/itm93128c6b4954c', 'Arctic Fox Pro Max Ambidextrous Optical Mouse', 'https://www.flipkart.com/arctic-fox-pro-max-ambidextrous-optical-mouse/p/itm93128c6b4954c'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/arctic-fox-pro-max-ambidextrous-optical-mouse/p/itm93128c6b4954c'),
                399.0, 4.2, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('arctic fox pureview transparent ambidextrous optical gaming mouse with upto 2400 dpi (4-level adjustable), silent click switches, show desktop button, metal scroll wheel, type-c rechargeable battery,');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'arctic fox pureview transparent ambidextrous optical gaming mouse with upto 2400 dpi (4-level adjustable), silent click switches, show desktop button, metal scroll wheel, type-c rechargeable battery,'),
                'flipkart', 'https://www.flipkart.com/arctic-fox-pureview-transparent-ambidextrous-optical-gaming-mouse-upto-2400-dpi-4-level-adjustable-silent-click-switches-show-desktop-button-metal-scroll-wheel-type-c-rechargeable-battery-body/p/itmd28f9c343e04e', 'Arctic Fox Pureview Transparent Ambidextrous Optical  Gaming Mouse with Upto 2400 DPI (4-Level Adjustable), Silent Click Switches, Show Desktop Button, Metal Scroll Wheel, Type-C Rechargeable Battery,', 'https://www.flipkart.com/arctic-fox-pureview-transparent-ambidextrous-optical-gaming-mouse-upto-2400-dpi-4-level-adjustable-silent-click-switches-show-desktop-button-metal-scroll-wheel-type-c-rechargeable-battery-body/p/itmd28f9c343e04e'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/arctic-fox-pureview-transparent-ambidextrous-optical-gaming-mouse-upto-2400-dpi-4-level-adjustable-silent-click-switches-show-desktop-button-metal-scroll-wheel-type-c-rechargeable-battery-body/p/itmd28f9c343e04e'),
                659.0, 4.5, 'results_wireless_mouse.csv'
            );
            
INSERT OR IGNORE INTO products (normalized_title) VALUES ('portronics toad 14 ambidextrous optical mouse with upto 1400 dpi, 3 million click button life, auto power saving, runs on single aa battery');

            INSERT INTO marketplace_listings
                (product_id, marketplace, listing_key, title, url)
            VALUES (
                (SELECT product_id FROM products
                 WHERE normalized_title = 'portronics toad 14 ambidextrous optical mouse with upto 1400 dpi, 3 million click button life, auto power saving, runs on single aa battery'),
                'flipkart', 'https://www.flipkart.com/portronics-toad-14-ambidextrous-optical-mouse-upto-1400-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm59ea00bb27990', 'Portronics Toad 14 Ambidextrous Optical Mouse with Upto 1400 DPI, 3 Million Click Button Life, Auto Power Saving, Runs on Single AA Battery', 'https://www.flipkart.com/portronics-toad-14-ambidextrous-optical-mouse-upto-1400-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm59ea00bb27990'
            )
            ON CONFLICT(listing_key) DO UPDATE SET
                title = excluded.title,
                url = COALESCE(excluded.url, marketplace_listings.url),
                last_seen_at = CURRENT_TIMESTAMP;
            

            INSERT INTO price_observations
                (listing_id, price, rating, source_file)
            VALUES (
                (SELECT listing_id FROM marketplace_listings
                 WHERE listing_key = 'https://www.flipkart.com/portronics-toad-14-ambidextrous-optical-mouse-upto-1400-dpi-3-million-click-button-life-auto-power-saving-runs-single-aa-battery/p/itm59ea00bb27990'),
                346.0, 4.1, 'results_wireless_mouse.csv'
            );
            
INSERT INTO collection_runs (source_file, rows_imported) VALUES ('results_mobile.csv', 43);
INSERT INTO collection_runs (source_file, rows_imported) VALUES ('results_wireless_mouse.csv', 62);