/* =====================
CHECK: users
===================== */
SELECT
    'users' AS table_name,
    d1.id,
    d1.rowchecksum AS d1checksum,
    d2.rowchecksum AS d2checksum
FROM
    (
        SELECT
            id,
            CRC32(CONCAT_WS('|', id, email, password, status, confirmed, confirmation_code, remember_token)) AS rowchecksum
        FROM FAMOUS_LIVE.users
    ) d1
    JOIN (
        SELECT
            id,
            CRC32(CONCAT_WS('|', id, email, password, active, confirmed, confirmation_code, remember_token)) AS rowchecksum
        FROM BUS_VII_LIVE.users
    ) d2 ON d1.id = d2.id
WHERE d1.rowchecksum <> d2.rowchecksum;

/* =====================
CHECK: customers
===================== */
SELECT
    'customers' AS table_name,
    d1.id,
    d1.rowchecksum AS d1checksum,
    d2.rowchecksum AS d2checksum
FROM
    (
        SELECT
            id,
            CRC32(CONCAT_WS('|', id, name, address, nrc, reseller_credits, used_amount, balance_amount, used_bonus, balance_bonus, ref_id, deleted_at)) AS rowchecksum
        FROM FAMOUS_LIVE.users
    ) d1
    JOIN (
        SELECT
            user_id,
            CRC32(CONCAT_WS('|', user_id, name, address, nrc, credit_allowance, used_amount, balance_amount, used_bonus, balance_bonus, ref_id, deleted_at)) AS rowchecksum
        FROM BUS_VII_LIVE.customers
    ) d2 ON d1.id = d2.user_id
WHERE d1.rowchecksum <> d2.rowchecksum;

/* =====================
CHECK: destinations
===================== */
SELECT 'destinations' AS table_name, d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id, name, meta_keyword, description, latitude, longitude, status, deleted_at)) as rowchecksum FROM FAMOUS_LIVE.destination) d1 JOIN (SELECT id, CRC32(CONCAT_WS('|',id, name, meta_keyword, description, latitude, longitude, is_active, deleted_at)) as rowchecksum FROM BUS_VII_LIVE.destinations) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* =====================
CHECK: stations
===================== */

SELECT 'stations' AS table_name, d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id, name, description, latitude, longitude, deleted_at)) as rowchecksum FROM FAMOUS_LIVE.station) d1 JOIN (SELECT id, CRC32(CONCAT_WS('|',id,name, description, latitude, longitude, deleted_at )) as rowchecksum FROM BUS_VII_LIVE.busstations) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* =====================
CHECK: bus_structure_types
===================== */
SELECT 'bus_structure_type' AS table_name, d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id,structure_type, structure_status)) as rowchecksum FROM FAMOUS_LIVE.busstructuretypes) d1 JOIN (SELECT id, CRC32(CONCAT_WS('|',id,structure_type, structure_status)) as rowchecksum FROM BUS_VII_LIVE.bus_structure_types) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* =====================
CHECK: busroutes
===================== */
SELECT d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id,bus_from, bus_to, reseller_lcomission, reseller_fcomission, local_sell_price, foreigner_sell_price, is_active)) as rowchecksum FROM FAMOUS_LIVE.bus) d1 JOIN (SELECT id, CRC32(CONCAT_WS('|',id,from_des, to_des, reseller_lcomission, reseller_fcomission, local_sell_price, foreigner_sell_price, is_active)) as rowchecksum FROM BUS_VII_LIVE.busroutes) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* =====================
CHECK: busschedules
===================== */
SELECT 'busschedules' AS table_name, d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id,bus_company_id, class, description, is_active, is_round_trip)) as rowchecksum FROM FAMOUS_LIVE.bus) d1 JOIN (SELECT id, CRC32(CONCAT_WS('|',id,buscompany_id, class, description, is_active, is_round_trip)) as rowchecksum FROM BUS_VII_LIVE.busschedules) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* =====================
CHECK: busroute_schedules
===================== */
SELECT 'busroute_schedules' AS table_name ,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id,id)) as rowchecksum FROM FAMOUS_LIVE.bus) d1 JOIN (SELECT id, schedule_id, CRC32(CONCAT_WS('|',schedule_id, busroute_id)) as rowchecksum FROM BUS_VII_LIVE.busroute_schedules) d2 on d1.id = d2.schedule_id WHERE d1.rowchecksum <> d2.rowchecksum;


/* =====================
CHECK: busseats
===================== */
SELECT 'busseats' AS table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id,bus_id, bus_structure_id, bus_travel_date, bus_info, prefix, col, seatMap, blockMap)) as rowchecksum FROM FAMOUS_LIVE.bus_seat_plan) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, schedule_id, bus_structure_id, travel_date, informations, prefix, col, seat_map, block_map)) as rowchecksum FROM BUS_VII_LIVE.busseats) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* =====================
CHECK: bookings
===================== */
SELECT 'bookings' as table_name,d1.id, d1.rowchecksum AS d1checksum, d2.rowchecksum AS d2checksum FROM ( SELECT id, CRC32(CONCAT_WS('|', id, b_ref, user_id, seat_id, bus_id, original_selling_price, travel_date, payment_method, adult, seat, selected_seat, ref, price, payment_complete, clear, user_clear, booking_expire, type, passenger_type, boarding_point, dropping_point, status)) AS rowchecksum FROM FAMOUS_LIVE.booking WHERE YEAR(travel_date) > 2024 ) d1 JOIN ( SELECT id, CRC32(CONCAT_WS('|', id, b_ref, user_id, seat_id, route_id, original_selling_price, travel_date, payment_method, adult, seat, selected_seat, ref,price, payment_complete, clear, user_clear, booking_expire, type, passenger_type, boarding_point, dropping_point, CASE WHEN status = 0 THEN 0 WHEN status = 1 THEN 2 WHEN status = 2 THEN 3 WHEN status = 3 THEN 5 WHEN status = 4 THEN 1 ELSE status END)) AS rowchecksum FROM BUS_VII_LIVE.bookings) d2 ON d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* ======================
CHECK: booking_seats
===================== */
SELECT 'booking_seats' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id,bus_id, seat_id, travel_date, selected_seat, expiry_date)) as rowchecksum FROM FAMOUS_LIVE.temp_seat) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, route_id, seat_id, travel_date, selected_seat, expiry_date)) as rowchecksum FROM BUS_VII_LIVE.booking_seats) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* ======================
CHECK: ticketing_bookings
===================== */
SELECT 'ticketing_bookings' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|',id, user_id, selected_date, amount)) as rowchecksum FROM FAMOUS_LIVE.save_bookings) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, user_id, selected_date, amount)) as rowchecksum FROM BUS_VII_LIVE.ticketing_bookings) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* ======================
CHECK: payments
===================== */
SELECT 'payments' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, booking_id, method, info)) as rowchecksum FROM FAMOUS_LIVE.payments) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, booking_id, method, info)) as rowchecksum FROM BUS_VII_LIVE.payments) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* ======================
CHECK: money
===================== */
SELECT 'money' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, name,payment_info, method, amount,payment_date, deleted_at)) as rowchecksum FROM FAMOUS_LIVE.money) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, name, payment_info,method,amount,payment_date, deleted_at)) as rowchecksum FROM BUS_VII_LIVE.credits) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* ======================
CHECK: bonuses
===================== */
SELECT 'bonuses' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, amount, name, expiry, remark)) as rowchecksum FROM FAMOUS_LIVE.bonus) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, amount, name, expiry, remark)) as rowchecksum FROM BUS_VII_LIVE.bonuses) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* ======================
CHECK: coupons
===================== */
SELECT 'coupons' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, code, times, initial_time, expiry, amount)) as rowchecksum FROM FAMOUS_LIVE.coupon) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, code, times, initial_time, expiry, amount)) as rowchecksum FROM BUS_VII_LIVE.coupons) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;


/* ======================
CHECK: specialoffers
===================== */
SELECT 'specialoffers' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, name, ref_code, amount, percentage, type, user_type, unlimited, available, from_place, to_place)) as rowchecksum FROM FAMOUS_LIVE.special_offer) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, name, ref_code, amount, percentage, type, customer_type, unlimited, available, from_place, to_place)) as rowchecksum FROM BUS_VII_LIVE.specialoffers) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* ======================
CHECK: withdraws
===================== */
SELECT 'withdraws' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, amount, name, method, remark, payment_info)) as rowchecksum FROM FAMOUS_LIVE.refunds) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id, amount, name, method, remark, payment_info)) as rowchecksum FROM BUS_VII_LIVE.withdraws) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* ======================
CHECK: social_logins
===================== */
SELECT 'social_logins' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, user_id, provider, provider_id, token)) as rowchecksum FROM FAMOUS_LIVE.social_logins) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id,user_id, provider, provider_id, token)) as rowchecksum FROM BUS_VII_LIVE.social_accounts) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;

/* ======================
CHECK: booking_emails
===================== */
SELECT 'booking_emails' as table_name,d1.id, d1.rowchecksum as d1checksum, d2.rowchecksum as d2checksum FROM (SELECT id, CRC32(CONCAT_WS('|', id, booking_id, seat_no, voucher_no, company, sender, sender_id)) as rowchecksum FROM FAMOUS_LIVE.booking_email WHERE booking_id in (SELECT id from FAMOUS_LIVE.booking WHERE year(travel_date) > 2024)) d1 JOIN (SELECT id,CRC32(CONCAT_WS('|',id,booking_id, seat_no, voucher_no, company, sender, sender_id)) as rowchecksum FROM BUS_VII_LIVE.booking_emails) d2 on d1.id = d2.id WHERE d1.rowchecksum <> d2.rowchecksum;





