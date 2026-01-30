rm(list = ls())

# Header ----

# Script name: 02_01_initial_analysis_process.R

# Purpose of script: First look at creating a process to review SF transition discrepencies 

# Project management: https://app.asana.com/1/10839262711470/project/1212447802612393/task/1213016373955103?focus=true

# Author: Jup Gill, Senior Director, Data Quality & Insights

# Date Created: 2026-01-29

# Notes:
# Reviewing the SMS Opt-In field as a first pass

# Directories, Libraries, Functions, and Values ----

setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
source("00_00_dir_lib_fun_val.R")

old_project_iter <- "dw-multi-region-01"
old_dataset_iter <- "npsp_mr"
old_table_iter <- "contact"
old_fields_select_iter <- "Id, AccountId, smagicinteract__SMSOptOut__c"
old_filter_field_iter <- "smagicinteract__SMSOptOut__c"
old_filter_value_iter <- "FALSE"
old_sql_query <- glue::glue("
  SELECT
    {old_fields_select_iter}
  FROM
    `{old_project_iter}.{old_dataset_iter}.{old_table_iter}`
  WHERE
    {old_filter_field_iter} = {old_filter_value_iter} 
")

new_project_iter <- "lee-data-mart"
new_dataset_iter <- "approved_tables"
new_table_iter <- "all_lee_members"
new_fields_select_iter <- "person_contact_id, legacy_member_id, user_id, account_id, sms_opt_in"
new_filter_field_iter <- "sms_opt_in"
new_filter_value_iter <- "false"
new_sql_query <- glue::glue("
  SELECT
    {new_fields_select_iter}
  FROM
    `{new_project_iter}.{new_dataset_iter}.{new_table_iter}`
  WHERE
    {new_filter_field_iter} = {new_filter_value_iter} 
")


# Datasets ----

old_sf_data <- bq_table_download(bq_project_query(old_project_iter,old_sql_query))
new_sf_data <- bq_table_download(bq_project_query(new_project_iter, new_sql_query))

full_data <- 
  left_join(
    new_sf_data,
    old_sf_data,
    by = join_by(legacy_member_id == Id)
  ) %>% 
  filter(!is.na(smagicinteract__SMSOptOut__c)) %>% 
  select(person_contact_id, legacy_member_id, old_sf_sms_opt_out = smagicinteract__SMSOptOut__c, current_sf_sms_opt_out = sms_opt_in)
