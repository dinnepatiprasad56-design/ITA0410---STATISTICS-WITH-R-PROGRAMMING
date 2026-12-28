# Create Farm Records

farms <- data.frame(
  Farm_ID = c("F001", "F002", "F003"),
  Farm_Name = c(
    "Green Farm",
    "Sunrise Farm",
    "Nature Farm"
  ),
  Location = c(
    "Chennai",
    "Vellore",
    "Kanchipuram"
  ),
  Area_Acres = c(10, 15, 12)
)

# Create Agricultural Factors

factors <- data.frame(
  Farm_ID = c("F001", "F002", "F003"),
  Crop = c("Rice", "Wheat", "Cotton"),
  Soil_Type = c("Clay", "Loamy", "Black"),
  Temperature = c(28, 26, 30)
)

# Create Environmental Observations

observations <- data.frame(
  Farm_ID = c("F001", "F002", "F003"),
  Moisture = c(40, 50, 35),
  Humidity = c(65, 70, 60),
  Rainfall = c(5, 8, 4)
)

# Merge Farm and Factor Data

integrated <- merge(
  farms,
  factors,
  by = "Farm_ID"
)

# Merge Environmental Data

integrated <- merge(
  integrated,
  observations,
  by = "Farm_ID"
)

# Calculate Average Environmental Indicator

integrated$Average_Environment <- (
  integrated$Temperature +
  integrated$Moisture +
  integrated$Humidity
) / 3

# Display Integrated Data

cat("Integrated Farm Data:\n")
print(integrated)

# Find Largest Farm

largest <- integrated[
  which.max(integrated$Area_Acres),
]

cat("\nLargest Farm:\n")
print(largest)

# Display Summary Statistics

cat("\nAgricultural Summary:\n")
print(summary(integrated))