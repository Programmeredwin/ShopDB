# ShopDB — Retail Inventory & Sales Analytics (T-SQL)

A relational SQL Server database built from scratch to model retail product inventory, enforce referential integrity, and generate business intelligence reports using T-SQL.

## Database Schema
- **Categories**: Stores product categories (`CategoryID` PK, `CategoryName`).
- **Products**: Stores inventory items (`ProductID` PK, `ProductName`, `Price`, `StockQuantity`, `CategoryID` FK).

## Key Business Queries Implemented
- **Inventory Valuation**: Calculated real-time shelf value (`Price * StockQuantity`) across product lines.
- **Stock Risk & Filtering**: Filtered low-stock and out-of-stock items using compound `WHERE` logic and operator precedence.
- **Category Performance Reports**: Joined `Products` and `Categories` with `GROUP BY`, `COUNT`, `MIN`, `MAX`, and `SUM` to rank category revenue potential and stock distribution.
