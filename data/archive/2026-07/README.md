# July 2026 SBDB data archive

The project author supplied these raw Parquet pages on November 28, 2026 and identified them as part of the July 2026 analysis. Each file retains its supplied name and bytes. The original download manifest, processed data, and accompanying results are still pending for this archive. The exact retrieval time and matching analysis code and configuration remain unverified.

## Raw pages received

| Batch | Files | Rows per file | Total rows | Total bytes |
| --- | ---: | ---: | ---: | ---: |
| 1 | 18 | 50,000 | 900,000 | 171,408,169 |

The page filenames encode zero-based query offsets. This batch reaches offset 1,000,000, with gaps at 150,000, 450,000, and 750,000. Coverage beyond this batch awaits later uploads. [SHA256SUMS](SHA256SUMS) lists every received file in [raw/](raw/).

All columns in all 18 files were read during intake. Across the batch there are 900,000 distinct, nonblank `spkid` values. The physical schema varies between pages. In this batch `pdes` is numeric through offset 800,000 and text from 850,000 onward. At offsets 900,000, 950,000, and 1,000,000, the `name` column is boolean and contains only nulls.

## Download and verify

Run these commands to download the current archive and check every listed file against the SHA-256 digest recorded at intake.

```sh
git clone --depth 1 --single-branch --branch archive-july-2026 https://github.com/AggressiveLlama/orbital-weirdness-atlas.git july-2026-archive
cd july-2026-archive/data/archive/2026-07
sha256sum --check SHA256SUMS
```
