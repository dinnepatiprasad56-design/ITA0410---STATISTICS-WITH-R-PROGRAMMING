# Create Multidimensional Array

observations <- array(
  c(
    40,28,65,5,
    42,29,67,8,
    45,30,70,6,
    35,27,60,4,
    37,28,62,5,
    39,29,64,7,
    50,26,75,10,
    52,27,77,12,
    54,28,78,9,
    45,25,70,8,
    47,26,72,9,
    49,27,74,11
  ),
  dim = c(2, 2, 3, 4)
)

# Assign Dimension Names

dimnames(observations) <- list(
  Farm = c("F001", "F002"),
  Field = c("FL01", "FL02"),
  Day = c("Day1", "Day2", "Day3"),
  Parameter = c(
    "Moisture",
    "Temperature",
    "Humidity",
    "Rainfall"
  )
)

# Display Array Dimensions

cat("Array Dimensions:\n")
print(dim(observations))

# Calculate Average Values

averages <- apply(
  observations,
  4,
  mean
)

cat("\nAverage Agricultural Observations:\n")
print(averages)

# Display First Farm Observations

cat("\nFarm F001 Observations:\n")
print(observations["F001", , , ])