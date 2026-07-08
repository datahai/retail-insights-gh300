CREATE TABLE raw_customers (
    customer_id        INT,
    first_name         VARCHAR(100),
    last_name          VARCHAR(100),
    email              VARCHAR(255),
    phone              VARCHAR(50),
    country_code       VARCHAR(10),
    loyalty_tier       VARCHAR(50),
    created_at         DATETIME,
    source_system      VARCHAR(50)
);

CREATE TABLE raw_products (
    product_id         INT,
    sku                VARCHAR(50),
    product_name       VARCHAR(255),
    category_name      VARCHAR(100),
    unit_price         DECIMAL(12,2),
    standard_cost      DECIMAL(12,2),
    is_active          BIT,
    created_at         DATETIME
);

CREATE TABLE raw_stores (
    store_id           INT,
    store_name         VARCHAR(255),
    region             VARCHAR(100),
    country_code       VARCHAR(10),
    opened_date        DATE
);

CREATE TABLE raw_orders (
    order_id           INT,
    customer_id        INT,
    store_id           INT,
    order_date         DATETIME,
    order_status       VARCHAR(50),
    sales_channel      VARCHAR(50),
    payment_method     VARCHAR(50),
    currency_code      VARCHAR(10),
    order_total        DECIMAL(12,2)
);

CREATE TABLE raw_order_items (
    order_item_id      INT,
    order_id           INT,
    product_id         INT,
    quantity           INT,
    unit_price         DECIMAL(12,2),
    discount_amount    DECIMAL(12,2),
    line_total         DECIMAL(12,2),
    return_flag        BIT
);

CREATE TABLE raw_inventory (
    inventory_snapshot_id INT,
    product_id            INT,
    store_id              INT,
    snapshot_date         DATE,
    on_hand_qty           INT,
    reserved_qty          INT,
    reorder_point         INT
);
