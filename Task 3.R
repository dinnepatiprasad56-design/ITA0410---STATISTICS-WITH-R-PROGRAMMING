# Create Agricultural Measurement Data

farm_data <- data.frame(
  Farm_ID = c("F001", "F002", "F003"),
  Field_Area = c(2, 1, 5000),
  Unit = c("acre", "hectare", "sqm")
)

# Define conversion function

convert_area <- function(area, unit) {

  if (area <= 0) {
    stop("Area must be positive")
  }

  if (unit == "acre") {
    return(area * 4046.8564224)
  }

  else if (unit == "hectare") {
    return(area * 10000)
  }

  else if (unit == "sqm") {
    return(area)
  }

  else {
    stop("Invalid measurement unit")
  }
}

# Convert measurements

farm_data$Area_Sqm <- mapply(
  convert_area,
  farm_data$Field_Area,
  farm_data$Unit
)

# Display prepared dataset

cat("Original Agricultural Data:\n")
print(farm_data[, 1:3])

cat("\nStandardized Agricultural Data:\n")
print(farm_data)
