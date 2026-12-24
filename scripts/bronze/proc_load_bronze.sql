/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;

Note:
    The BULK INSERT paths point to 'C:\e-commerce project\datasets'.
    Change them to the folder where you saved the datasets.
===============================================================================
*/
USE olistDataWarehouse;
GO
	
create or alter procedure bronze.load_bronze as
begin
    declare  @batch_start_time datetime, @batch_end_time datetime;
    set @batch_start_time = getdate();
    truncate table bronze.customers;
    bulk insert bronze.customers
    from 'C:\e-commerce project\datasets\olist_customers_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        CODEPAGE = '65001',
        TABLOCK
    );

    truncate table bronze.geolocation;
    bulk insert bronze.geolocation
    from 'C:\e-commerce project\datasets\olist_geolocation_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        CODEPAGE = '65001',
        TABLOCK
    );

    truncate table bronze.order_items;
    bulk insert bronze.order_items
    from 'C:\e-commerce project\datasets\olist_order_items_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        CODEPAGE = '65001',
        TABLOCK
    );
    
    truncate table bronze.order_payments;
    bulk insert bronze.order_payments
    from 'C:\e-commerce project\datasets\olist_order_payments_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        CODEPAGE = '65001',
        TABLOCK
    );



    truncate table bronze.order_reviews;
    bulk insert bronze.order_reviews
    from 'C:\e-commerce project\datasets\olist_order_reviews_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0d0a',
        CODEPAGE = '65001',
        TABLOCK
    );

  

    truncate table bronze.orders;
    bulk insert bronze.orders
    from 'C:\e-commerce project\datasets\olist_orders_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        CODEPAGE = '65001',
        TABLOCK
    );



    truncate table bronze.products;
    bulk insert bronze.products
    from 'C:\e-commerce project\datasets\olist_products_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        CODEPAGE = '65001',
        TABLOCK
    );

    
    truncate table bronze.sellers;
    bulk insert bronze.sellers
    from 'C:\e-commerce project\datasets\olist_sellers_dataset.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        CODEPAGE = '65001',
        TABLOCK
    );

    truncate table bronze.product_category_name_translation;
    bulk insert bronze.product_category_name_translation
    from 'C:\e-commerce project\datasets\product_category_name_translation.csv'
    with(
	    FORMAT = 'CSV',         
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0d0a',
        CODEPAGE = '65001',
        TABLOCK
    );
    set @batch_end_time = getdate();
        print '=========================================='
        print 'Loading Bronze Layer is Completed';
        print 'Total Load Duration: ' + cast(datediff(second, @batch_start_time, @batch_end_time) as nvarchar) + ' seconds';
end
