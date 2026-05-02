-- Syntax ALTER TABLE a
--        ADD CLNSTRAINT a_fkey FOREIGN KEY (b_id) REFERENCES b (id);  

ALTER TABLE customers
ADD CONSTRAINT customers_pk PRIMARY KEY ("customerID");

ALTER TABLE employees
ADD CONSTRAINT employees_pk PRIMARY KEY ("employeeID");

ALTER TABLE shippers
ADD CONSTRAINT shippers_pk PRIMARY KEY ("shipperID");

ALTER TABLE suppliers 
ADD CONSTRAINT suppliers_pk PRIMARY KEY ("supplierID");

ALTER TABLE categories
ADD CONSTRAINT categories_pk PRIMARY KEY ("categoryID");

ALTER TABLE regions
ADD CONSTRAINT region_pk PRIMARY KEY ("regionID");

ALTER TABLE orders
ADD CONSTRAINT orders_pk PRIMARY KEY ("orderID");

ALTER TABLE products 
ADD CONSTRAINT products_pk PRIMARY KEY ("productID");

ALTER TABLE territories
ADD CONSTRAINT territories_pk PRIMARY KEY ("territoryID");

ALTER TABLE order_details
ADD CONSTRAINT order_details_pk PRIMARY KEY ("orderID", "productID");


-- ALTER TABLE a
-- ADD CONSTRAINT a_b_fk FOREIGN KEY (b_id) REFERENCES b (id);

ALTER TABLE territories
ADD CONSTRAINT territories_regions_fk FOREIGN KEY ("regionID") REFERENCES regions ("regionID");

ALTER TABLE orders
ADD CONSTRAINT orders_customers_fk FOREIGN KEY ("customerID") REFERENCES customers ("customerID");

ALTER TABLE orders
ADD CONSTRAINT orders_employee_fk FOREIGN KEY ("employeeID") REFERENCES employees ("employeeID");

ALTER TABLE orders
ADD CONSTRAINT orders_shippers_fk FOREIGN KEY ("shipVia") REFERENCES shippers ("shipperID");

ALTER TABLE products
ADD CONSTRAINT products_supplier_fk FOREIGN KEY ("supplierID") REFERENCES suppliers ("supplierID");

ALTER TABLE products
ADD CONSTRAINT products_categories_fk FOREIGN KEY ("categoryID") REFERENCES categories ("categoryID");

ALTER TABLE order_details
ADD CONSTRAINT order_details_products_fk FOREIGN KEY ("productID") REFERENCES products ("productID");

ALTER TABLE product_reviews
ADD CONSTRAINT product_reviews_products_fk FOREIGN KEY ("productID") REFERENCES products ("productID");

ALTER TABLE order_details 
ADD CONSTRAINT order_details_orders_fk FOREIGN KEY ("orderID") REFERENCES orders ("orderID");

