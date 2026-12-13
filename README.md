# Olist Analytics Platform

Batch ELT pipeline on GCP: Airflow, BigQuery, dbt, Terraform, GitHub Actions.

## Problem
Olist sells through several sources (orders, payments, reviews, sellers). Data arrives as raw CSVs with quality issues, there are no tests, and each analyst computes revenue differently. The goal is to build one reliable, tested, automated pipeline that gives everyone the same numbers

## Architecture
(Add the diagram from docs/)

CI test.
