# Mohamed Hesham · Data analysis portfolio

[Interactive portfolio](https://midoeletsh2005-ux.github.io/) · [LinkedIn](https://www.linkedin.com/in/mohamed-hesham-544b5a358/)

I study Business Information Systems at HIMC in Ras El Bar, Egypt, and expect to graduate in June 2027. I am looking for data analyst internships and junior roles.

## Selected work

| Question | Finding | Work samples |
| --- | --- | --- |
| How much of BikeStore’s order value became completed sales? | 1,445 of 1,615 orders were completed. They account for 6.66M of 7.69M in net order value. | [SQL](bikestore.sql) · [PDF](bikestore.pdf) |
| How do Olist ratings vary with delivery delays? | Across 95,824 reviewed deliveries, mean ratings were 4.29 on time or early and 2.27 late. | [SQL](olist.sql) · [PDF](olist.pdf) |
| Can the road safety tables be joined reliably? | All casualty and vehicle keys matched a collision. 53 collision records lacked both coordinates. Analysis in progress. | [SQL](road-safety.sql) |

## Reproduce the analysis

Use Microsoft SQL Server and run each read-only script in its own dataset’s database. Import the source tables under dbo. Use numeric types for measures, datetime2 for Olist timestamps and NULL for missing coordinates. The website displays aggregate snapshots, so changing the input tables does not update the site automatically.

- **BikeStore** uses the 2016–2018 teaching dataset. The local schema names the unit price column Price. Map list_price to Price if needed. Use Orders, Order_Items and Stores. Order_status 4 means completed. Net order value is after discounts, before any status filter.
- **[Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)** uses olist_orders_dataset and olist_order_reviews_dataset as orders and order_reviews. The portfolio analysis uses calendar dates and averages reviews within each order. The original Power BI report compares timestamps, so same-day deliveries can be classified differently. Ratings show association, not causation.
- **[Road safety](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data)** uses the 2021–2025 Great Britain extract as Collisions, Casualty and Vehicle. Check the year range before comparing updated releases. Keep records without coordinates for non-spatial totals. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).

The SQL samples include selected original queries and portfolio adaptations. Aggregate results were checked against the source spreadsheets and CSVs. No raw customer data, database backups or embedded Power BI models are distributed.

## Project repositories

| Project | Question | Evidence |
|---|---|---|
| [Olist](https://github.com/midoeletsh2005-ux/olist-ecommerce-analysis) | How do customer ratings vary with delivery delays? | 95,824 reviewed orders · SQL queries · 11 DAX measures · 3 dashboard pages |
| [BikeStore](https://github.com/midoeletsh2005-ux/bikestore-sales-analysis) | Which orders should count toward sales? | 1,445 completed orders · SQL reconciliation · Power BI model |
| [GB road safety](https://github.com/midoeletsh2005-ux/gb-road-safety) | Can three tables be joined without double counting? | 513,801 collisions · data quality checks in progress |
