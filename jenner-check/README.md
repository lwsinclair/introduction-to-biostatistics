# Jenner compatibility bundles

This directory was added by a pull request from
[Jenner](https://jenneranalytics.com). Each `tNNN_*` subdirectory is a
small, self-contained SAS bundle derived from code in this repository.
Running a bundle sends its SAS to the Jenner API and shows you the log,
listing, and any output datasets it produced — a quick way to see your
own code run on Jenner.

## What's in here

```
jenner-check/
├── README.md            # this file
├── run_jenner.sh        # runner (bash + curl); .bat and .sas equivalents included
├── run_jenner.bat       # Windows runner
├── run_jenner.sas       # SAS-driven runner
└── tNNN_…/
    ├── script.sas       # the SAS under test (adapted from this repo)
    ├── autoexec.sas     # options + any setup prepended before script.sas
    ├── expected.json    # stable fields pinned from a passing run
    ├── expected/        # human-readable snapshot (log.txt, output.txt, files.md)
    └── meta.json        # which file in this repo each bundle came from
```

## How to run it

From inside `jenner-check/`:

```bash
./run_jenner.sh --list          # list the bundles
./run_jenner.sh --all           # run every bundle
./run_jenner.sh t001_a02_proc_means   # run one bundle
```

The runner needs only `bash` and `curl`. It concatenates each bundle's
`autoexec.sas` and `script.sas`, posts them to the Jenner API, and prints
the result. Nothing is installed and nothing in your repo is modified.

## The bundles

| Bundle | From | Exercises |
|--------|------|-----------|
| `t001_a02_proc_means`     | `assignment-02/program-02.sas` | PROC MEANS over SASHELP demo tables (mean/std/n/nmiss/min/max, CLASS, WHERE) |
| `t002_a03_proc_summary`   | `assignment-03/assignment-03.sas` | PROC SUMMARY with IDGROUP/MINID, GROUPINTERNAL, PRELOADFMT, custom PROC FORMAT ranges |
| `t003_a04_univariate_cv`  | `assignment-04/assignment-04-code.sas` | PROC UNIVARIATE normality tests + PROC MEANS coefficient of variation |

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`, and we'll stop.

## About

Jenner is a SAS-compatible engine. Full context is at
[jenneranalytics.com](https://jenneranalytics.com).
