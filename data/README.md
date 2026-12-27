# Source data

Raw files are not committed to this repository. The data consists of three NSAP pension-beneficiary resources on data.gov.in, fetched with a free API key.

The API truncates CSV responses at 50,000 characters, so fetch each resource in pages using `limit` and `offset`, then combine the pages. Check the downloaded row counts against 26,946, 26,635, and 26,378 for the three scheme resources, and 785 for the LGD district list.
