
create external table if not exists `local-axis-472619-t2.bronze_dataset.orders`(

order_id int64,
customer_id int64,
order_date string,
total_amount float64,
updated_at string

)
OPTIONS(
  FORMAT="JSON",
  URIS = ["gs://retailer-datalake-projas/landing/retailer-db/orders/*.json"]
);

create external table if not exists `local-axis-472619-t2.bronze_dataset.customers`
(
  customer_id int64,
  name string,
  email string,
  updated_at string
)
options(
  format='JSON',
  uris=['gs://retailer-datalake-projas/landing/retailer-db/customers/*.json']
);


create external table if not exists `local-axis-472619-t2.bronze_dataset.products`
(
  product_id int64,
  name string,
  category_id int64,
  price float64,
  updated_at string
)
options
(
  format='JSON',
  uris=['gs://retailer-datalake-projas/landing/retailer-db/products/*.json']
);

create external table if not exists `local-axis-472619-t2.bronze_dataset.categories`
(
  category_id int64,
  name string,
  updated_at string
)
options
(
  format='JSON',
  uris=['gs://retailer-datalake-projas/landing/retailer-db/categories/*.json']
);

create external table if not exists `local-axis-472619-t2.bronze_dataset.order_items`
(
  order_item_id int64,
  order_id int64,
  product_id int64,
  quantity int64,
  price float64,
  updated_at string
)
options
(
  format= 'JSON',
  uris=['gs://retailer-datalake-projas/landing/retailer-db/order_items/*.json']
);

create external table if not exists `local-axis-472619-t2.bronze_dataset.suppliers`
(
  supplier_id int64,
  supplier_name string,
  contact_name string,
  phone string,
  email string,
  address string,
  city string,
  country string,
  created_at string
)
options(
  format='JSON',
  uris=['gs://retailer-datalake-projas/landing/supplier-db/suppliers/*.json']
);

create external table if not exists `local-axis-472619-t2.bronze_dataset.product_suppliers`
(
  supplier_id int64,
  product_id int64,
  supply_price float64,
  last_updated string
)
options(
  format='JSON',
  uris=['gs://retailer-datalake-projas/landing/supplier-db/product_suppliers/*.json']
);

create or replace external table `local-axis-472619-t2.bronze_dataset.customer_reviews`(
  id string,
  customer_id int64,
  product_id int64,
  rating int64,
  review_text string,
  review_date string
)
options
(
  format='PARQUET',
  uris=['gs://retailer-datalake-projas/landing/customer_reviews/customer_reviews_*.parquet']
)




