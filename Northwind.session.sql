SELECT 
    *
FROM information_schema.table_constraints tc
WHERE tc.constraint_type = 'PRIMARY KEY'
    AND tc.table_schema = 'public';



SELECT column_name, data_type 
FROM information_schema.columns
WHERE table_name = 'products';

SELECT column_name FROM information_schema.columns
WHERE table_name = 'product_reviews';

ALTER TABLE product_reviews
RENAME COLUMN productid to "productID"