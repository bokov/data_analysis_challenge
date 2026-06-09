#'---
#' title: "Data Analysis Challenge"
#' author: "Your Name^1^"
#' abstract: |
#'  | Brief description of the analysis purpose and scope.
#'  | Can span multiple lines
#' documentclass: article
#' description: "One-line description for metadata."
#' output:
#'   html_document:
#'     toc: true
#'     toc_float: true
#'     code_folding: hide
#'     number_sections: true
#'     clean: false
#'     self_contained: true
#'     keep_md: true
#'     fig_caption: true
#'---

#+ init, echo=FALSE, message=FALSE, warning=FALSE
# init ----
debug <- 0;
knitr::opts_chunk$set(echo=debug>-1, warning=debug>0, message=debug>0, class.output="scroll-20", attr.output='style="max-height: 150px; overflow-y: auto;"');

library(rio);         # import/export any file format
library(dplyr);       # data manipulation
library(lubridate);   # date functions
library(tidyr);       # reshaping data
library(purrr);       # functional programming
library(broom);       # tidy model output
library(tidymodels);  # train/test splitting, modeling framework
library(skimr);       # quick data summaries
library(ggplot2);     # visualisation
library(GGally);      # extended ggplot2 pairs plots
library(pander);      # table rendering
library(ggalluvial);  # sankey diagrams
# Add other libraries as needed for specific functionality or to make the code shorter and more elegant

options(max.print = 200);
panderOptions('table.split.table', Inf); panderOptions('table.style', 'rmarkdown');

.rndseed <- 42;
data_path <- file.path('.','data');

