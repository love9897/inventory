# Inventory Order API

Laravel 12 REST API for multi-vendor products and orders.

## Answers

### 1. How did you stop the same stock being sold twice?

Order creation uses `DB::transaction()` and `lockForUpdate()`.

- `lockForUpdate()` locks the product row while an order is being created.
- Another order for the same product must wait for that lock.
- After the first order reduces stock, the next order sees the new stock value.
- If stock is not enough, Laravel returns `422` and the full order is cancelled.

### 2. What is the cache key, and when is the cache cleared?

The product-list key is:

```text
products:list:v{version}:{sha1(normalized filters + user ID + role)}
```

The key contains `search`, `category_id`, `status`, `min_price`, `max_price`,
`sort_by`, `sort_order`, `page`, user ID, and user role. User details are included
so one vendor cannot receive another vendor's cached products.

`Cache::remember()` stores a product list for 300 seconds. The product-list cache is
cleared after product create, update, delete, and after an order reduces stock. Only
product-list cache is cleared; other application cache is kept.

### 3. Which indexes did you add, and which query does each one help?

No extra custom performance indexes were added. The current schema has:

- Primary keys for direct record lookup.
- `products.sku` unique index for SKU uniqueness/lookups.
- Foreign-key indexes for product vendor/category, order customer, and order-item
  order/product/vendor relationships. They support product ownership/category
  filters, vendor order `whereHas` queries, and loading order items.

At higher traffic, I would check slow queries with `EXPLAIN` before adding more
indexes. Possible indexes are `products(vendor_id, status, category_id)` for vendor
product filters and `order_items(vendor_id, order_id)` for vendor order queries.

### 4. How are prices stored, and why?

`products.price`, `order_items.price`, and `orders.total_amount` use
`DECIMAL(10,2)`. This avoids common floating-point price errors. Each order item
saves the product price at checkout, so later price changes do not change old orders.

### 5. What breaks first at 1,000 orders per minute?

The first problem is likely a popular product with many people ordering it at once.
Only one request can lock and update that product's stock at a time, so other requests
must wait. Also, using the database for cache adds more database load.

At that scale, I would use Redis for cache, monitor slow queries and locks, add
indexes based on real queries, and move non-critical work such as emails to queues.

### 6. What did you skip or simplify, and why?

- The last-unit race test is skipped because it needs two real requests at the same
  time against one MySQL/InnoDB test database. Normal PHPUnit tests run one request
  at a time.
- A product change clears all product-list cache pages. This is safe and simple.
  More targeted cache clearing can be added later with Redis.
- No custom composite indexes were added without checking real production queries.
