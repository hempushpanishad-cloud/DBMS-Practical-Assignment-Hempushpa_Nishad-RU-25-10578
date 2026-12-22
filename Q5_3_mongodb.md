# 5.3 MongoDB representation

```json
{
  "_id": 1,
  "order_date": "2026-12-01",
  "customer": { "customer_id": 1, "name": "Anil" },
  "items": [
    { "product_id": 1, "name": "Pen", "quantity": 5, "unit_price": 10 },
    { "product_id": 2, "name": "Book", "quantity": 1, "unit_price": 80 }
  ],
  "total": 130
}
```

- **Embedded:** order items, because they are read with the order and are limited in number. Name and price are copied to preserve what was true at purchase time.
- **Referenced:** `customer_id` and `product_id` point to separate `customers` and `products` collections, which change independently.
