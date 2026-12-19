# Dumbbench

A Perl module and a command-line program, `dumbbench`, for benchmarking
Perl code and external commands with realistic uncertainties. Steffen
Mueller wrote it. brian d foy maintains and releases it.

This file is in the repo but isn't distributed (see `MANIFEST.SKIP`).

## Layout

* `lib/Dumbbench.pm` runs the benchmarks and loads the XS. `$VERSION`
  lives here, and `lib/Benchmark/Dumb.pm` has to have the same one.
* `lib/Dumbbench/Instance/` has the three things you can benchmark:
  `Cmd`, `PerlEval` and `PerlSub`.
* `lib/Dumbbench/Report.pm`, `Baseline.pm` and `Scaling.pm` do the tables,
  the JSON and CSV, and the `--sizes` runs.
* `lib/Benchmark/Dumb.pm` is a partial stand-in for Benchmark.pm.
* `Dumbbench.xs` is the glue, `db_core.c` has the clocks and `db_stats.c`
  has the statistics. `ppport.h` is generated.
* `bin/dumbbench` is the program.
* `simulator/` and `r/` are side tools. The simulator needs SOOT.
* `MANIFEST` lists the files in the distribution. Add new files to it.

## Perl and prerequisites

* The minimum is perl 5.8.5, and CI runs 5.8. Don't use `//`, `say`,
  `s///r` or anything else newer. The C code has fallbacks for compilers
  without C99.
* It needs a C compiler and Statistics::CaseResampling 1.10 or later.
* SOOT is optional and soft-deprecated.

## Tests

* This is an XS module, so build it first: `perl Makefile.PL`, `make`, then
  `make test`. `prove -l` doesn't work. `prove -b t/` does after `make`.
* There's no `t/test_manifest`. Every `t/*.t` file runs.
* Use `t/lib/SyntheticInstance.pm` to test statistics. It plays back
  timings you give it, so the test doesn't depend on the machine.
* The `xt/at_000_*` tests compare live timings and are TODO on purpose.

## Behavior to know about

* Passing `variability_measure` or `outlier_rejection` to `new` turns on
  the pre-0.600 estimator.
* The dry run is subtracted for `Cmd`, but skipped for `PerlSub` and
  `PerlEval` unless it's asked for or has its own code.
* The two-stage mode throws away its pilot runs to avoid bias.
* Saved baselines say `schema_version` 1. Other versions are refused.
* The code in `lib/` indents with two spaces. `Makefile.PL` uses tabs.
