# July 2026 SBDB data archive

The complete July raw snapshot contains 32 Parquet pages and the [original download manifest](raw/manifest.json). The project author supplied these files on November 28, 2026. All retain their original names and bytes.

The manifest records retrieval from the NASA/JPL Small-Body Database on **July 21, 2026 at 03:53:55 UTC**. The query selected asteroids with `0 <= e < 1` and a defined inclination. JPL reported 1,553,106 matching objects at both the start and end of the download.

## Raw pages received

| Upload | Parquet files | Rows | Parquet bytes |
| --- | ---: | ---: | ---: |
| 1 | 18 | 900,000 | 171,408,169 |
| 2 | 9 | 403,106 | 76,320,034 |
| 3 | 5 | 250,000 | 47,730,666 |
| **Total** | **32** | **1,553,106** | **295,458,869** |

The filenames cover every expected offset from 0 through 1,550,000 in steps of 50,000. The first 31 pages have 50,000 rows each. The final page has 3,106. All 38 fields listed in the manifest were read from every page.

The 1,553,106 rows have 1,553,106 distinct, nonblank `spkid` values. Retaining rows with `condition_code <= 5` or a missing code yields 1,381,626 rows. Both population counts match the [published July diagnostics](../../../results/tables/metric_diagnostics.csv).

The physical schema varies between pages. The designation `pdes` is numeric through offset 800,000 and text from 850,000 onward. From offset 900,000 onward the `name` column is boolean and contains only nulls.

The processed dataset and the author's result-file uploads are pending for this archive. Exact reproduction of the July results still requires verification of the matching analysis code and configuration.

## Download and verify

[SHA256SUMS](SHA256SUMS) records the SHA-256 digest of the original manifest and each raw page. Run these commands to download the archive and verify the files.

```sh
git clone --depth 1 --single-branch --branch archive-july-2026 https://github.com/AggressiveLlama/orbital-weirdness-atlas.git july-2026-archive
cd july-2026-archive/data/archive/2026-07
sha256sum --check SHA256SUMS
```
