PY=python3
YEAR?=2024
DATA=data/NYC_311_$(YEAR).csv

.PHONY: counts precompute bokeh

counts:
	$(PY) src/borough_complaints.py -i $(DATA) -s $(YEAR)-01-01 -e $(YEAR)-02-29 -o out/jan_feb_counts.csv

precompute:
	$(PY) src/precompute_monthly_response.py

bokeh:
	cd bokeh_app && bokeh serve --show main.py
