-- 1. Top 10 customers by total spend
SELECT c.FirstName, c.LastName, SUM(i.Total) AS total_spent
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId
ORDER BY total_spent DESC
LIMIT 10;

-- 2. Best-selling genres by number of tracks sold
SELECT g.Name, COUNT(*) AS tracks_sold
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY tracks_sold DESC;

-- 3. Monthly revenue trend
SELECT strftime('%Y-%m', InvoiceDate) AS month, SUM(Total) AS revenue
FROM Invoice
GROUP BY month
ORDER BY month;

-- 4. Average order value by country
SELECT c.Country, AVG(i.Total) AS avg_order_value
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.Country
ORDER BY avg_order_value DESC;

-- 5. Customers inactive for 6+ months (potential churn risk)
SELECT c.FirstName, c.LastName, MAX(i.InvoiceDate) AS last_purchase
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId
HAVING last_purchase < (SELECT date(MAX(InvoiceDate), '-6 months') FROM Invoice);

-- 6. Top employees ranked by sales they supported (window function)
SELECT e.FirstName, e.LastName, SUM(i.Total) AS total_sales,
RANK() OVER (ORDER BY SUM(i.Total) DESC) AS sales_rank
FROM Employee e
JOIN Customer c ON e.EmployeeId = c.SupportRepId
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY e.EmployeeId
ORDER BY sales_rank;

-- 7. Most popular artists by tracks sold
SELECT ar.Name, COUNT(*) AS tracks_sold
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Album al ON t.AlbumId = al.AlbumId
JOIN Artist ar ON al.ArtistId = ar.ArtistId
GROUP BY ar.Name
ORDER BY tracks_sold DESC
LIMIT 10;