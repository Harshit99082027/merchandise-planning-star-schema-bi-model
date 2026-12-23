SELECT d.month, p.category, s.channel, SUM(f.units) units, SUM(f.returns) returns,
ROUND(SUM(f.net_sales),0) net_sales, ROUND(100.0*SUM(f.returns)/SUM(f.units),2) return_rate_pct,
ROUND(SUM(f.net_sales)/SUM(f.units-f.returns),0) net_price_per_unit
FROM fact_sales f JOIN dim_date d ON f.date_key=d.date_key
JOIN dim_product p ON f.product_key=p.product_key JOIN dim_store s ON f.store_key=s.store_key
GROUP BY d.month,p.category,s.channel ORDER BY d.month,net_sales DESC;
