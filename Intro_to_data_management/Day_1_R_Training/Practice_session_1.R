# =============================================================================
# MONDAY – DAY 1: PRACTICAL SESSION
# INTRODUCTION TO R OBJECTS
# =============================================================================

# =============================================================================
# STORING DATA IN R
# =============================================================================

# -----------------------------------------------------------------------------
# 1. VECTORS
# -----------------------------------------------------------------------------
# A vector is a one-dimensional collection of values of the same basic type.

v <- c(10, 5, 25, 33, 7, 15, 73, 33, 3)

v
class(v)
length(v)

# Indexing
v[1]              # first element
v[3:5]            # elements 3 to 5
v[c(1, 4, 7)]     # selected elements
v[v > 20]         # logical indexing
v[-3]             # returns  the vector ‘v’ minus the third element.
v[length(v)]      # designates the last element of the vector ‘vec’.


# -----------------------------------------------------------------------------
# 2. MATRICES
# -----------------------------------------------------------------------------
# A matrix is two-dimensional and all elements have the same basic type.

# Option 1: combine vectors
ID <- 1:9
Height <- c(165, 160, 162, 184, 189, 175, 172, 179, 152)

m1 <- cbind(ID, Height)

m1
class(m1)

# Option 2: create directly
?matrix

m2 <- matrix(
  c(1, 165, 2, 169, 3, 162, 4, 184, 5, 189,
    6, 175, 7, 172, 8, 179, 9, 152),
  ncol = 2,
  byrow = TRUE
)

colnames(m2) <- c("ID", "Height")

m2
class(m2)

# Indexing: object[row, column]
m2[1, ]             # first row
m2[, 2]             # second column
m2[3, 2]            # row 3, column 2
m2[, "Height"]      # column by name
m2[1:3, ]           # first three rows


# -----------------------------------------------------------------------------
# 3. DATA FRAMES
# -----------------------------------------------------------------------------
# A data frame is two-dimensional, but columns can have different data types.

?data.frame

df <- data.frame(
  Country = c("Zambia", "UK", "Brazil", "France", "Morocco", "Japan",
              "Mexico", "Denmark", "New Zealand", "Nigeria"),
  Mean_temperature = c(32, 8.45, 24.95, 10.70, 17.10, 11.15,
                       21.00, 6.95, 19.53, 27.00)
)

df
class(df)
str(df)
dim(df)
names(df)

# Indexing
df[1, ]                              # first row
df[, 1]                              # first column
df$Country                           # column by name
df[1:3, "Country"]                   # selected rows + column
df[1:3, c("Country", "Mean_temperature")]


# -----------------------------------------------------------------------------
# 4. LISTS
# -----------------------------------------------------------------------------
# Lists can contain objects of different types and sizes.

?list

my_list <- list(
  participant = "P001",
  age = 34,
  sex = "Male",
  temperatures = c(36.5, 36.8, 37.0),
  eligible = TRUE
)

my_list

# Indexing
my_list[1]                  # returns a list
my_list[[1]]                # extracts the object inside
my_list$age                 # element by name
my_list$temperatures        # temperatures vector
my_list$temperatures[2]     # second temperature


# -----------------------------------------------------------------------------
# 5. ARRAYS
# -----------------------------------------------------------------------------
# Arrays extend matrices to more than two dimensions.

?array

my_array <- array(
  1:24,
  dim = c(3, 4, 2)
)

my_array
class(my_array)
dim(my_array)

# Indexing: object[row, column, layer]
my_array[1, 1, 1]          # one element
my_array[, , 1]            # first 2D layer
my_array[1, , ]             # first row across layers


# =============================================================================
# OBJECT CLASSES
# =============================================================================
# R packages can create specialised objects using systems such as S3, S4 and S7.


# -----------------------------------------------------------------------------
# 6. S3 OBJECTS
# -----------------------------------------------------------------------------
# S3 is a flexible object-oriented system.

model <- lm(
  Mean_temperature ~ 1,
  data = df
)

model
class(model)


# Real-world S3 example: spatial data using sf
library(sf)

places <- data.frame(
  site = c("A", "B", "C"),
  longitude = c(28.28, 28.31, 28.34),
  latitude = c(-15.41, -15.39, -15.43)
)

places_sf <- st_as_sf(
  places,
  coords = c("longitude", "latitude"),
  crs = 4326
)

places_sf
class(places_sf)

# Access information
places_sf$site
st_geometry(places_sf)
st_crs(places_sf)


# -----------------------------------------------------------------------------
# 7. S4 OBJECTS
# -----------------------------------------------------------------------------
# S4 is a more formal object system with explicitly defined slots.

?setClass

setClass(
  "Participant",
  slots = list(
    pin = "character",
    age = "numeric"
  )
)

participant_s4 <- new(
  "Participant",
  pin = "P001",
  age = 34
)

participant_s4
class(participant_s4)

# Access S4 slots
participant_s4@pin
participant_s4@age
slotNames(participant_s4)


# Real-world S4 example: older spatial objects using sp
library(sp)

places_sp <- data.frame(
  site = c("A", "B", "C"),
  longitude = c(28.28, 28.31, 28.34),
  latitude = c(-15.41, -15.39, -15.43)
)

coordinates(places_sp) <- ~ longitude + latitude

places_sp
class(places_sp)

# Examine slots
slotNames(places_sp)
places_sp@proj4string
places_sp@data


# -----------------------------------------------------------------------------
# 8. S7 OBJECTS
# -----------------------------------------------------------------------------
# S7 is a newer object-oriented system for R.
# For this course, you only need to know that it exists.

library(S7)

packageVersion("S7")


# =============================================================================
# SUMMARY
# =============================================================================
#
# Vector       x[i]
# Matrix       x[row, column]
# Data frame   x[row, column], x$column
# List         x[i], x[[i]], x$name
# Array        x[i, j, k]
# S3           often $, [, [[
# S4           object@slot
#
# Modern sf objects -> mainly S3
# Older sp objects   -> S4
# =============================================================================