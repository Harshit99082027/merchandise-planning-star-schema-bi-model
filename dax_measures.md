# Documented measure definitions (for a Power BI semantic model)

```dax
Net Sales = SUM(fact_sales[net_sales])
Units Sold = SUM(fact_sales[units])
Return Rate % = DIVIDE(SUM(fact_sales[returns]), SUM(fact_sales[units]))
Net Price per Unit = DIVIDE([Net Sales], SUM(fact_sales[units]) - SUM(fact_sales[returns]))
Sell-Through % = DIVIDE([Units Sold], [Units Sold] + SUM(fact_inventory[units_on_hand]))
```
Star schema: fact_sales joined to dim_date, dim_product and dim_store on surrogate keys; measures are defined once and reused across reports. These definitions were authored for this project and validated against the SQL outputs; no production Power BI deployment is claimed.
