# Create Agricultural Dataset

data <- data.frame(
  Farm_ID = c(
    "F001", "F001",
    "F002", "F002",
    "F003", "F003"
  ),
  Crop = c(
    "Rice", "Wheat",
    "Rice", "Cotton",
    "Wheat", "Cotton"
  ),
  Area = c(5, 3, 4, 2, 6, 3)
)

# Create Farm-by-Crop Matrix

matrix_data <- xtabs(
  Area ~ Farm_ID + Crop,
  data = data
)

# Calculate Farm-wise Total

farm_total <- rowSums(matrix_data)

# Calculate Crop-wise Total

crop_total <- colSums(matrix_data)

# Display Matrix

cat("Farm-by-Crop Matrix:\n")
print(matrix_data)

# Display Farm Totals

cat("\nFarm-wise Total Area:\n")
print(farm_total)

# Display Crop Totals

cat("\nCrop-wise Total Area:\n")
print(crop_total)

# Display Overall Area

cat("\nOverall Cultivated Area:\n")
print(sum(matrix_data))