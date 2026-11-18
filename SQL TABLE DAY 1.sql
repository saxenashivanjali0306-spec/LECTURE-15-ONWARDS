--The Case of ITC for Investing the data base and Creating the tables-

CREATE TABLE distributors (
  distributor_id INTEGER PRIMARY KEY,
  name           TEXT NOT NULL,
  city           TEXT,
  region         TEXT,
  phone          TEXT
  );
  
  -- Dropping the table--
  DROP TABLE distributors;
  
  -- Create another table name Products--
  CREATE TABLE PRODUCTS (
    PRODUCT_ID INTEGER PRIMARY KEY,
    PRODUCT_NAME TEXT NOT NULL UNIQUE,
    BRAND TEXT,
    CATEGORY TEXT NOT NULL,
    PRICE REAL CHECK(PRICE>0),
    STOCK INTEGER DEFAULT 0
    );
  
  CREATE TABLE SALES (
    SALE_ID INTEGER PRIMARY KEY,
    PRODUCT_ID INTEGER,
    DISTRIBUTOR_ID INTEGER,
    SALE_DATE TEXT,
    QUANTITY INTEGER CHECK (QUANTITY>0),
    AMOUNT REAL,
    FOREIGN KEY (PRODUCT_ID) REFERENCES PRODUCTS(PRODUCT_ID),
    FOREIGN KEY (DISTRIBUTOR_ID) REFERENCES DISTRIBUTORS(DISTRIBUTORS_ID)
    );