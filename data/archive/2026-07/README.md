# July 2026 SBDB data archive

The July archive contains the raw snapshot, both processed datasets, 12 result tables, and 12 figures. The raw snapshot includes 32 Parquet pages and the [original download manifest](raw/manifest.json). The project author supplied the raw snapshot, processed datasets, and result tables on November 28, 2026. The raw files retain their original names and bytes.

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

## Processed datasets and results

Both original Parquet files are stored as numbered binary parts of up to 8 MiB. The last part of each file is shorter. The [parts directory](processed/parts/) holds the bytes in file order. The [whole-file checksums](processed/SHA256SUMS) identify the original Parquet files.

| Original filename | Rows | Bytes | Archived parts |
| --- | ---: | ---: | ---: |
| `sbdb_orbital_weirdness_sbdb_asteroids_20260721T034404Z.parquet` | 1,553,106 | 387,162,952 | 47 |
| `sbdb_class_relative_metrics.parquet` | 1,381,626 | 477,914,591 | 57 |

The global dataset covers every raw SPK ID when compared as an integer. The class-relative dataset covers every ID in the quality-screened population. Its `W_visible` and `H_KL` values agree exactly with the corresponding global rows.

All 12 supplied CSVs are in [results/tables](../../../results/tables/). Eight matched the existing files byte for byte. The four additions are `rank_stability_quality_screen.csv`, `top_H_KL_near_zero.csv`, `top_H_KL_signed_ascending.csv`, and `top_W_visible.csv`.

The project author supplied the [12 July figures in WebP format](figures/) on December 3, 2026. The archive preserves their filenames and bytes as received. [Figure 04](figures/04_semimajor_axis_eccentricity_W_visible.webp) shows eccentricity versus semimajor axis, colored by `W_visible`.

Exact reproduction of the July results still requires verification of the matching analysis code and configuration.

## Download, verify, and restore

[SHA256SUMS](SHA256SUMS) lists the raw manifest, the 32 raw pages, all 12 result tables, all 12 WebP figures, and each archived binary part. Run these commands from a shell with Git and GNU coreutils.

```sh
git clone --depth 1 --single-branch --branch archive-july-2026 https://github.com/AggressiveLlama/orbital-weirdness-atlas.git july-2026-archive
cd july-2026-archive/data/archive/2026-07
sha256sum --check SHA256SUMS
./processed/restore.sh
```

The restore script concatenates each set of parts in order, checks the whole-file SHA-256 digest, and places the verified original in `processed/`. Restoring both files uses 865,077,543 bytes of additional disk space. To restore just one, pass its original filename to the script.
