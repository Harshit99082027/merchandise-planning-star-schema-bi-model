# Merchandise Planning Star-Schema BI Model

A star-schema business intelligence model for merchandise planning on simulated footwear sales: fact and dimension tables, SQL reporting queries, and documented DAX measure definitions for a Power BI semantic model.

**Data:** labelled simulated data generated in `analysis.py` (seed 42); no real company or client data.

## Method
Generated 60,000 labelled simulated sales lines with date, product and store dimensions. Built the star schema in SQLite, ran monthly category/channel reporting SQL, and documented reusable DAX measures in `dax_measures.md`, validating definitions against SQL outputs.

## Findings
- Star-schema model over 60,000 simulated sales lines: net sales Rs 70.35 crore, return rate 5.95%.
- Slides leads net sales (Rs 23.11 crore); highest return rate is Sandals at 6.00%, a reporting cut planners can act on.
- SQL aggregation and documented DAX measure definitions agree by construction on the same fact table.

## Limitations
Simulated sales; no Snowflake warehouse or production Power BI workspace was used, and DAX measures are authored definitions, not a deployed semantic model.

## How to run
```bash
pip install pandas numpy scipy
python3 analysis.py
```
Outputs are written to `outputs/` and source extracts to `data/`.

## Action and impact
Finding: Rs 13.27 crore discount sat in simulated sales; Sandals-Digital discounted deepest at 16.63% and returned 6.20%. Action: cap that cell's discounting to the overall rate in the planning model and shift open-to-buy to Slides, the Rs 23.11 crore lead category. Impact: Rs 3.79 lakh excess discount identified in one cell; recovering half protects Rs 1.9 lakh margin. Simulated data, scenario.
