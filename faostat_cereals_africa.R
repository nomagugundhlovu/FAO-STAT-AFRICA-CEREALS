# ============================================================
# FAOSTAT AFRICA CEREALS DATA
# ============================================================

# Install packages if needed
install.packages(c("httr", "jsonlite", "dplyr", "readr"))

# Load packages
library(httr)
library(jsonlite)
library(dplyr)
library(readr)

# FAOSTAT API
BASE_URL <- "https://faostatservices.fao.org/api/v1/en"

# Project information
cat("FAOSTAT Africa Cereals Project\n")
cat("Domain: QCL - Crops and livestock products\n")
cat("Period: 1961 to latest available year\n")

# ============================================================
# TEST FAOSTAT CONNECTION
# ============================================================

url <- paste0(BASE_URL, "/codes/area/QCL")

response <- GET(url)

# Check whether FAOSTAT responded
status_code(response)

# Show the response
content(response, "text", encoding = "UTF-8")
