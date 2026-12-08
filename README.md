
<!-- README.md is generated from README.Rmd. Please edit that file -->

# openMSE <img src='man/figures/logo.png' align="right" height="139" />

<!-- badges: start -->

[![CRAN
status](https://www.r-pkg.org/badges/version/openMSE)](https://CRAN.R-project.org/package=openMSE)
[![R-CMD-check](https://github.com/Blue-Matter/openMSE/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Blue-Matter/openMSE/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

`openMSE` is an umbrella R package for building operating models,
analyzing fishery data, and conducting management strategy evaluation
(MSE) for a wide range of fisheries. Installing `openMSE` installs the
core packages of the [openMSE](https://openMSE.com) collection, and
`library(openMSE)` attaches them in a single step.

## openMSE 2.0

`openMSE` 2.0 is a major release built on `MSEtool` 4.0. It introduces a
modular operating model structure, with stock, fleet, observation, and
implementation components defined as independent objects, and a
closed-loop MSE workflow based on `om`, `hist`, and `mse` objects. The
[technical documentation](https://docs.openMSE.com) covers this workflow
with worked examples.

Functions in `openMSE` that work only with `Hist` and `MSE` objects are
deprecated. See [NEWS](https://openmse.openmse.com/news/) for details.

## Core packages

- [MSEtool](https://msetool.openmse.com): the Management Strategy
  Evaluation toolkit. Contains the functions for constructing operating
  models, simulating fishery dynamics, and evaluating management
  procedures using closed-loop simulation.
- [DLMtool](https://dlmtool.openmse.com): the Data-Limited Methods
  toolkit. A collection of data-limited management procedures that can
  be evaluated using MSE.
- [SAMtool](https://samtool.openmse.com): the Stock Assessment Methods
  toolkit. A collection of assessment models and assessment-based
  management procedures for data-moderate and data-rich fisheries,
  including the Rapid Conditioning Model for conditioning operating
  models.

## Installation

Install the released version from [CRAN](https://CRAN.R-project.org):

``` r
install.packages("openMSE")
```

Or the development version from GitHub:

``` r
# install.packages("pak")
pak::pak("Blue-Matter/openMSE")
```

## Usage

``` r
library(openMSE)
```

`library(openMSE)` attaches `MSEtool`, `DLMtool`, and `SAMtool`, and
reports any functions that mask functions in other attached packages.
Hide the startup message with `options(openMSE.quiet = TRUE)`.

## Documentation

- **[openMSE.com](https://openMSE.com)**: general information about the
  openMSE framework
- **[docs.openMSE.com](https://docs.openMSE.com)**: technical manual
  with worked examples covering operating model construction,
  simulation, and MSE analysis
- **[openmse.openmse.com](https://openmse.openmse.com)**: `openMSE`
  package website, including quick-reference cheatsheets
- Function references for [MSEtool](https://msetool.openmse.com),
  [DLMtool](https://dlmtool.openmse.com), and
  [SAMtool](https://samtool.openmse.com)

## About

<a href="https://bluematterscience.com"><img src="man/figures/bluematter.png" align="right" height="70" alt="Blue Matter Science" /></a>
The `openMSE` packages are developed and maintained by [Blue Matter
Science](https://bluematterscience.com), a consultancy that provides
quantitative fisheries science, stock assessment and management strategy
evaluation (MSE) services. Blue Matter also develops
[Slick](https://slick.bluematterscience.com/).
