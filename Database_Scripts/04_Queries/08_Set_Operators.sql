USE SmartShop;

-- =========================================================================

-- Example 5.1: UNION (Get a distinct list of cities where we have users OR suppliers)
SELECT city, 'Customer Location' AS Role FROM Users
UNION
SELECT city, 'Supplier Location' AS Role FROM Suppliers;

-- Example 5.2: UNION ALL (Get all cities including duplicates, showing volume)
SELECT city FROM Users
UNION ALL
SELECT city FROM Suppliers;

-- Example 5.3: INTERSECT Emulation (Find cities where we have BOTH customers AND suppliers)
SELECT DISTINCT city
FROM Users
WHERE city IN (SELECT DISTINCT city FROM Suppliers);

-- Example 5.4: EXCEPT Emulation (Find cities where we have customers but NO suppliers)
SELECT DISTINCT city
FROM Users
WHERE city NOT IN (SELECT DISTINCT city FROM Suppliers);
