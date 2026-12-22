# 4.2 Normalization

## Anomalies in the single table
- **Insertion:** a new product cannot be added until someone orders it.
- **Deletion:** deleting the only order for a product loses the product.
- **Update:** changing a customer's city means editing many rows.

## FDs and key
Order_ID → Order_Date, Customer_ID; Customer_ID → Customer_Name, Customer_City; Product_ID → Product_Name, Unit_Price; (Order_ID, Product_ID) → Quantity.
Candidate key: (Order_ID, Product_ID). Assumption: a product's price does not change over time.

## Steps
- **1NF:** one product per row, atomic values.
- **2NF:** Order(Order_ID, Order_Date, Customer_ID, Customer_Name, Customer_City), Product(Product_ID, Product_Name, Unit_Price), Order_Item(Order_ID, Product_ID, Quantity).
- **3NF:** move Customer(Customer_ID, Customer_Name, Customer_City) out of Order.
- **BCNF:** every determinant is a key in its table, so no further split is needed.

Joins are on keys of the referenced tables, so the decomposition is lossless. Each FD can be enforced inside one table, so dependencies are preserved.
