# Temporal-Aware NL2SQL
Resolving which version of a rule was in force for the period a question asks about.

A temporal-aware natural-language-to-SQL system that resolves which version of a rule was in force for the period a question asks about, and says why it cannot answer when it cannot.

## Problem
Natural-language-to-SQL systems have no clock. When a policy rule has been revised, the system applies the current version to a historical question, the query executes, and it returns a number that is wrong and indistinguishable from a correct one. The system also cannot say why a question produced no answer, so a genuine zero, a period no rule covered, a period with no data, and an ambiguous financial year all look identical from outside.

## What it does
Temporal-Aware NL2SQL addresses three sub-problems: calendar grounding, meaning the Indian financial year from April to March, which SQL does not know about; effective-dated rule versions written in prose, where the version in force on the asked date is selected; and data-freshness anchoring, meaning relative periods resolve against the latest verified loaded month rather than the system clock. Temporal resolution is deterministic code; only the SQL is generated.

## Data
NSAP pension beneficiary counts from data.gov.in, three resources, one per scheme, released under the National Data Sharing and Accessibility Policy, with LGD district codes. The raw files are not included; see `data/README.md` for how to fetch them.

## Status
Design stage. Nothing implemented yet.

## Layout
- `data/` documents the source data; `data/raw/` is reserved for fetched files.
- `db/` contains the PostgreSQL schema.
- `rules/` contains the rule index and dated prose versions.
- `pipeline/` is reserved for data loading and temporal resolution.
- `retrieval/` is reserved for rule retrieval.
- `eval/` is reserved for evaluation.
- `app/` is reserved for the API and application.
- `results/` is reserved for outputs and reports.
