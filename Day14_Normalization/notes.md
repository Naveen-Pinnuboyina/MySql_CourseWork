# Day 14: Normalization

- 1NF: one value per cell. 2NF: no dependency on only part of a key. 3NF: no dependency between non-key columns.
- Goal: less repetition and fewer update mistakes.
- Bad design: orders(order_id, cust_name, cust_city, products). Split it as below.
