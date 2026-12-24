/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables
    if they already exist.
      Run this script to re-define the DDL structure of 'bronze' Tables
===============================================================================
*/
USE olistDataWarehouse;
GO

DROP TABLE IF EXISTS bronze.customers;
CREATE TABLE bronze.customers (
    customer_id              NVARCHAR(50),
    customer_unique_id       NVARCHAR(50),
    customer_zip_code_prefix NVARCHAR(10),
    customer_city            NVARCHAR(100),
    customer_state           NVARCHAR(10)
);
GO

DROP TABLE IF EXISTS bronze.geolocation;
CREATE TABLE bronze.geolocation (
    geolocation_zip_code_prefix NVARCHAR(10),
    geolocation_lat             NVARCHAR(50),
    geolocation_lng             NVARCHAR(50),
    geolocation_city            NVARCHAR(100),
    geolocation_state           NVARCHAR(50)
);
GO

DROP TABLE IF EXISTS bronze.orders;
CREATE TABLE bronze.orders (
    order_id                      NVARCHAR(50),
    customer_id                   NVARCHAR(50),
    order_status                  NVARCHAR(30),
    order_purchase_timestamp      NVARCHAR(30),
    order_approved_at             NVARCHAR(30),
    order_delivered_carrier_date  NVARCHAR(30),
    order_delivered_customer_date NVARCHAR(30),
    order_estimated_delivery_date NVARCHAR(30)
);
GO

DROP TABLE IF EXISTS bronze.order_items;
CREATE TABLE bronze.order_items (
    order_id            NVARCHAR(50),
    order_item_id       NVARCHAR(10),
    product_id          NVARCHAR(50),
    seller_id           NVARCHAR(50),
    shipping_limit_date NVARCHAR(30),
    price               NVARCHAR(30),
    freight_value       NVARCHAR(30)
);
GO

DROP TABLE IF EXISTS bronze.order_payments;
CREATE TABLE bronze.order_payments (
    order_id             NVARCHAR(50),
    payment_sequential   NVARCHAR(10),
    payment_type         NVARCHAR(30),
    payment_installments NVARCHAR(10),
    payment_value        NVARCHAR(30)
);
GO

DROP TABLE IF EXISTS bronze.order_reviews;
CREATE TABLE bronze.order_reviews (
    review_id               VARCHAR(50),
    order_id                VARCHAR(50),
    review_score            INT,
    review_comment_title    NVARCHAR(500),
    review_comment_message  NVARCHAR(4000),
    review_creation_date    NVARCHAR(50),
    review_answer_timestamp NVARCHAR(50)
);
GO

DROP TABLE IF EXISTS bronze.products;
CREATE TABLE bronze.products (
    product_id                 NVARCHAR(50),
    product_category_name      NVARCHAR(100),
    product_name_lenght        NVARCHAR(10),
    product_description_lenght NVARCHAR(10),
    product_photos_qty         NVARCHAR(10),
    product_weight_g           NVARCHAR(20),
    product_length_cm          NVARCHAR(20),
    product_height_cm          NVARCHAR(20),
    product_width_cm           NVARCHAR(20)
);
GO

DROP TABLE IF EXISTS bronze.sellers;
CREATE TABLE bronze.sellers (
    seller_id              NVARCHAR(50),
    seller_zip_code_prefix NVARCHAR(10),
    seller_city            NVARCHAR(100),
    seller_state           NVARCHAR(10)
);
GO

DROP TABLE IF EXISTS bronze.product_category_name_translation;
CREATE TABLE bronze.product_category_name_translation (
    product_category_name         NVARCHAR(100),
    product_category_name_english NVARCHAR(100)
);
GO
