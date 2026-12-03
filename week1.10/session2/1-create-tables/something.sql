CREATE TABLE loyalty_accounts (
    account_id TYPE integer,
    customer_id TYPE integer,
    date_created TYPE integer,
    email TYPE text NOT NULL UNIQUE,
    tier TYPE text NOT NULL,
    PRIMARY KEY (account_id, ...),
    FOREIGN KEY (customer_id)
    REFERENCES other_table(column)
);

CREATE TABLE rewards (
    reward_id TYPE integer,
    order_id TYPE integer,
    point_cost TYPE integer,
    PRIMARY KEY (reward_id, ...),
    FOREIGN KEY (order_id)
    REFERENCES other_table(column)
);

CREATE TABLE redemptions (
    column_name TYPE constraints,
    column_name TYPE constraints,
    PRIMARY KEY (column, ...),
    FOREIGN KEY (column)
    REFERENCES other_table(column)
);

SELECT o.order_id, r.name
FROM orders JOIN restaurants r ON o.order_id = r.order_id