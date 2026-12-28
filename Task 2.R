# Create Farm Data

farm <- data.frame(
  Farm_ID = c("F001", "F002", "F003"),
  Farm_Name = c(
    "Green Farm",
    "Sunrise Farm",
    "Nature Farm"
  ),
  Owner = c("Ravi", "Kumar", "Arun"),
  Location = c(
    "Chennai",
    "Vellore",
    "Kanchipuram"
  ),
  Total_Area = c(10, 15, 12)
)

# Create Field Data

field <- data.frame(
  Field_ID = c("FL01", "FL02", "FL03"),
  Farm_ID = c("F001", "F001", "F002"),
  Field_Name = c(
    "North Field",
    "South Field",
    "East Field"
  ),
  Field_Area = c(4, 6, 8),
  Soil_Type = c("Clay", "Loamy", "Black"),
  Irrigation = c(
    "Drip",
    "Canal",
    "Sprinkler"
  )
)

# Combine Farm and Field Data

combined <- merge(
  farm,
  field,
  by = "Farm_ID"
)

# Display Farm Records

cat("Farm Records:\n")
print(farm)

# Display Field Records

cat("\nField Records:\n")
print(field)

# Display Combined Records

cat("\nIntegrated Farm and Field Data:\n")
print(combined)
