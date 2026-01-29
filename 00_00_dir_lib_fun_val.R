# Header ----

# Script name: 00_00_dir_lib_fun_val.R

# Purpose of script: List the directories, libraries, values, and functions for The SF Gap Tansition Project project

# Project management: https://app.asana.com/1/10839262711470/project/1212447802612393/task/1213016373955103?focus=true

# Author: Jup Gill, Senior Director, Data Quality & Insights

# Date Created: 2026-01-29

# Notes:


# Directories ----

PROJ_01RAW <- "G:/My Drive/_Bin/01_raw"
PROJ_02PROD <- "G:/My Drive/_Bin/02_prod"
PROJ_03TEST <- "G:/My Drive/_Bin/03_test"
PROJ_04FINAL <- "G:/My Drive/_Bin/04_final"

# Libraries ----

library(tidyverse)
library(janitor)
library(googlesheets4)
library(bigrquery)

bq_auth(email = Sys.getenv("LEE_EMAIL"))
gs4_auth(email = Sys.getenv("LEE_EMAIL"))
gemini.R::setAPI(Sys.getenv("GEMINI_API_ADVANCED"))

# Functions ----



# Values ----

