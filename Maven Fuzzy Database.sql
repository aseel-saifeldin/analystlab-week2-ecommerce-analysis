
USE mavenfuzzyfactory;

CREATE TABLE order_items (
    order_item_id INT NOT NULL,
    created_at DATETIME NOT NULL,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    is_primary_item TINYINT NOT NULL,
    price_usd DECIMAL(10,2) NOT NULL,
    cogs_usd DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_item_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/HP/Downloads/order_items q.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    order_item_id,
    created_at,
    order_id,
    product_id,
    is_primary_item,
    price_usd,
    cogs_usd
);


CREATE TABLE website_sessions (
    website_session_id INT NOT NULL,
    created_at DATETIME NOT NULL,
    user_id INT NOT NULL,
    is_repeat_session TINYINT NOT NULL,
    utm_source VARCHAR(255),
    utm_campaign VARCHAR(255),
    utm_content VARCHAR(255),
    device_type VARCHAR(50),
    http_referer VARCHAR(500),
    PRIMARY KEY (website_session_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


SET GLOBAL local_infile = 1;


LOAD DATA LOCAL INFILE 'C:/Users/HP/Downloads/website_sessions SQL.csv'
INTO TABLE website_sessions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    website_session_id,
    created_at,
    user_id,
    is_repeat_session,
    utm_source,
    utm_campaign,
    utm_content,
    device_type,
    http_referer
);

DESCRIBE website_sessions;
DESCRIBE orders_mav;
DESCRIBE order_items;
DESCRIBE `order_item_refunds SQL`;
DESCRIBE product;

SELECT*
FROM order_items2;

CREATE TABLE order_items2
SELECT*
FROM order_items;

ALTER TABLE order_items2
MODIFY COLUMN created_at DATETIME;

CREATE TABLE order_mav2
SELECT*
FROM orders_mav;

ALTER TABLE order_mav2
MODIFY COLUMN created_at DATETIME;

CREATE TABLE order_refunds
SELECT*
FROM `order_item_refunds SQL`;

ALTER TABLE order_refunds
MODIFY COLUMN created_at DATETIME;

CREATE TABLE products
SELECT*
FROM product;

ALTER TABLE products
MODIFY COLUMN created_at DATETIME;

ALTER TABLE order_mav2
RENAME COLUMN ï»¿order_id TO order_id;

CREATE TABLE website_sessions2
SELECT*
FROM website_sessions;

SELECT COUNT(DISTINCT order_id)
FROM order_mav2;

select sum(price_usd) as total_revenue
from order_items2;

 ALTER TABLE products
RENAME COLUMN ï»¿product_id TO product_id;


 WITH Cta1 AS (
 SELECT
        a.product_id,
        a.price_usd,
        b.product_name
    FROM order_items2 AS a
    JOIN products AS b
        ON a.product_id = b.product_id
)
SELECT
    product_id,
    product_name,
    SUM(price_usd) AS revenue
FROM Cta1
GROUP BY product_id, product_name
ORDER BY revenue DESC
LIMIT 5;

select*
from website_sessions2;

select count(distinct website_session_id) as total_session,
utm_source
from website_sessions2
group by utm_source
order by total_session desc;


SELECT
    utm_campaign,
    utm_content,
    http_referer,
    COUNT(*) AS total_sessions
FROM website_sessions2
WHERE utm_source IS NULL
GROUP BY
    utm_campaign,
    utm_content,
    http_referer
ORDER BY total_sessions DESC;



SELECT
    CASE
        WHEN utm_source IS NOT NULL THEN utm_source
        WHEN http_referer LIKE '%gsearch.com%' THEN 'gsearch'
        WHEN http_referer LIKE '%bsearch.com%' THEN 'bsearch'
        ELSE 'Unknown'
    END AS marketing_source,

    COUNT(DISTINCT website_session_id) AS total_sessions

FROM website_sessions2

GROUP BY marketing_source
ORDER BY total_sessions DESC;

select count(distinct website_session_id) as total_session,
device_type
from website_sessions2
group by device_type
order by total_session desc;

SELECT COUNT(DISTINCT website_session_id)
FROM website_sessions2;

SELECT
    (SELECT COUNT(DISTINCT order_id)
     FROM order_mav2) * 100.0
    /
    (SELECT COUNT(DISTINCT website_session_id)
     FROM website_sessions2) AS conversion_rate;
     
     select *
     from order_refunds;
     
     alter table order_refunds
     rename column ï»¿order_item_refund_id to order_item_refund_id;
     
     select count(distinct order_item_refund_id), sum(refund_amount_usd) as value_of_refund_items
     from order_refunds
	;
    
    select*
    from order_items2;
    
    select month(created_at) , monthname(created_at), count(distinct order_id) as total_order, sum(price_usd) as revenue
    from order_items2
    group by  month(created_at) , monthname(created_at)
    order by month(created_at) , monthname(created_at) desc;
    
    select year(created_at), count(distinct order_id) as total_order, sum(price_usd) as revenue
    from order_items2
    group by  year(created_at)
    order by year(created_at) desc;
    
    select year(created_at) as `year` , monthname(created_at), count(distinct order_id) as total_order, sum(price_usd) as revenue
    from order_items2
    group by  `year`,monthname(created_at)
    order by `year` desc;
    
    select*
    from order_items2;
    
    
    SELECT
    SUM(price_usd) / COUNT(DISTINCT order_id) AS average_order_value
FROM order_items2;

describe order_refunds;



DROP TABLE IF EXISTS dashboard_overview;

CREATE TABLE dashboard_overview AS;

SELECT
    


    o.order_id,
    o.created_at AS order_created_at,

    oi.order_item_id,
    oi.product_id,
    p.product_name,

    oi.price_usd AS item_revenue,
    oi.cogs_usd,

    COALESCE(r.refund_count, 0) AS refund_count,
    COALESCE(r.refund_value, 0) AS refund_value

FROM website_sessions2 AS s

LEFT JOIN order_mav2 AS o
    ON s.website_session_id = o.website_session_id

LEFT JOIN order_items2 AS oi
    ON o.order_id = oi.order_id

LEFT JOIN products AS p
    ON oi.product_id = p.product_id

LEFT JOIN (
    SELECT
        order_item_id,
        COUNT(DISTINCT order_item_refund_id) AS refund_count,
        SUM(refund_amount_usd) AS refund_value
    FROM order_refunds
    GROUP BY order_item_id
) AS r
    ON oi.order_item_id = r.order_item_id;




