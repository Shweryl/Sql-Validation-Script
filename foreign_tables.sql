/*===============================
check foreign key for money table
===============================*/
SELECT
    'money' AS table_name,
    old.user_id,
    old.total_count AS old_count,
    new.total_count AS new_count,
    (new.total_count - old.total_count) AS diff
FROM
    (
        SELECT
            m.user_id,
            COUNT(*) AS total_count
        FROM
            FAMOUS_LIVE.money AS m
        GROUP BY
            m.user_id
    ) old
    LEFT JOIN (
        SELECT
            c.user_id,
            COUNT(*) AS total_count
        FROM
            BUS_VII_LIVE.credits AS cr
            JOIN BUS_VII_LIVE.customers AS c ON cr.customer_id = c.id
        GROUP BY
            c.user_id
    ) new ON old.user_id = new.user_id
WHERE
    old.total_count <> new.total_count
    OR new.user_id IS NULL;

/*===============================
check foreign key for booking email
===============================*/
SELECT
    'booking_email' AS table_name,
    old.member_id,
    old.total_count AS old_count,
    new.user_id,
    new.total_count AS new_count,
    (old.total_count - new.total_count) AS diff
FROM
    (
        SELECT
            be.member_id,
            COUNT(*) AS total_count
        FROM
            FAMOUS_LIVE.booking_email AS be
        WHERE
            booking_id IN (
                SELECT
                    id
                FROM
                    FAMOUS_LIVE.booking
                WHERE
                    YEAR (travel_date) > 2024
            )
        GROUP BY
            be.member_id
    ) old
    JOIN (
        SELECT
            bc.user_id,
            COUNT(*) AS total_count,
            be.member_id
        FROM
            BUS_VII_LIVE.booking_emails AS be
            JOIN BUS_VII_LIVE.customers AS bc ON be.member_id = bc.id
        GROUP BY
            bc.user_id,
            be.member_id
    ) new ON old.member_id = new.user_id where old.total_count != new.total_count;


/*===============================
check foreign key for ticketing
===============================*/
SELECT
    'ticketings' AS table_name,
    t.user_id
FROM
    BUS_VII_LIVE.ticketings AS t
where
    user_id not in (
        SELECT
            model_id
        from
            BUS_VII_LIVE.model_has_roles
    );

/*===============================
check foreign key for bonus
===============================*/

SELECT 
    'bonus' AS table_name,
    old.user_id AS old_user_id,
    new.user_id AS new_user_id,
    old.total_count AS old_count,
    new.total_count AS new_count,
    (new.total_count - old.total_count) AS diff
FROM (
    SELECT 
        m.user_id, 
        COUNT(*) AS total_count
    FROM FAMOUS_LIVE.bonus AS m
    GROUP BY m.user_id
) old
LEFT JOIN (
    SELECT 
        c.user_id,
        COUNT(*) AS total_count
    FROM BUS_VII_LIVE.bonuses AS cr
    JOIN BUS_VII_LIVE.customers AS c 
          ON cr.customer_id = c.id
    GROUP BY c.user_id
) new
ON old.user_id = new.user_id
WHERE old.total_count <> new.total_count 
   OR new.user_id IS NULL;


/*===============================
check foreign key for refunds
===============================*/
SELECT 
    'refunds' AS table_name,
    old.user_id AS old_user_id,
    new.user_id AS new_user_id,
    old.total_count AS old_count,
    new.total_count AS new_count,
    (new.total_count - old.total_count) AS diff
FROM (
    SELECT 
        m.user_id, 
        COUNT(*) AS total_count
    FROM FAMOUS_LIVE.refunds AS m
    GROUP BY m.user_id
) old
LEFT JOIN (
    SELECT 
        c.user_id,
        COUNT(*) AS total_count
    FROM BUS_VII_LIVE.withdraws AS cr
    JOIN BUS_VII_LIVE.customers AS c 
          ON cr.customer_id = c.id
    GROUP BY c.user_id
) new
ON old.user_id = new.user_id
WHERE old.total_count <> new.total_count 
   OR new.user_id IS NULL;


/*===============================
check foreign key for booking
===============================*/
SELECT 
    old.member_id AS old_member_id,
    new.user_id AS new_member_id,
    old.total_count AS old_count,
    new.total_count AS new_count,
    (new.total_count - old.total_count) AS diff
FROM (
    SELECT 
        m.member_id, 
        COUNT(*) AS total_count
    FROM FAMOUS_LIVE.booking AS m where year(travel_date) > 2024
    GROUP BY m.member_id
) old
LEFT JOIN (
    SELECT 
        c.user_id,
        COUNT(*) AS total_count
    FROM BUS_VII_LIVE.bookings AS cr
    JOIN BUS_VII_LIVE.customers AS c 
          ON cr.member_id = c.id
    GROUP BY c.user_id
) new
ON old.member_id = new.user_id
WHERE old.total_count <> new.total_count;


/*===============================
check foreign key for reseller_bookings
===============================*/
SELECT 
    old.member_id AS old_member_id,
    new.user_id AS new_member_id,
    old.total_count AS old_count,
    new.total_count AS new_count,
    (new.total_count - old.total_count) AS diff
FROM (
    SELECT 
        m.member_id, 
        COUNT(*) AS total_count
    FROM FAMOUS_LIVE.reseller_sales AS m 
    GROUP BY m.member_id
) old
LEFT JOIN (
    SELECT 
        c.user_id,
        COUNT(*) AS total_count
    FROM BUS_VII_LIVE.reseller_bookings AS cr
    JOIN BUS_VII_LIVE.customers AS c 
          ON cr.customer_id = c.id
    GROUP BY c.user_id
) new
ON old.member_id = new.user_id
WHERE old.total_count <> new.total_count;

