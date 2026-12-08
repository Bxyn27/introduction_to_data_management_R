12 + 3

Reasearch_Students <- c("Richard","Caren","Buumba","Theresa","Ronald","Emmanuel","Chibwaya")

temperature <- c(31, 30, 27, 29, 32, 32, 31)
temperature = c(31, 30, 27, 29, 32, 32, 31)          
12/3
sqrt(69)
exp(0.158)
log(10)

#very_similar_to "="

2L
1:10-- 1 to 10
TRUE
T --short for TRUE
mean (temperature)
# class(Reasearch_Students)--data_type


# extrating data is called indexing/return



# vector is conrusted using 'c()'
v <- c(12, 12, 14, 15, 25, 27)
v[3] # to return the 3rd element
Reasearch_Students[3]

length(v) # how long are the elements

v [2:6] #returns a range of characters in the list eg 2nd to 6th

v[c(1, 3, 5)] # returns characters in specific positions eg 2 3 5 

temperature[temperature>30] # always name the vector before you query in this case temperature
temperature[2:5] #return anything not in position 1
temperature[-1] 
temperature[-2:-5] returns anything outside the range specified

#Matrices
ID <- 1:9
Height <- c(150,165, 160, 162,184,187,190,194,200)
m1 <- cbind(ID, Height)
m1
class(m1)

help("matrix")

# Create Directly

m2 <- matrix( c(1,150, 2,165,3,160,4,162, 5,184, 6,187, 7,190, 8,194, 9,200), ncol= 2,
  byrow = TRUE)
  
  colnames(m2) <- c("ID", "Height")
  m2
  #By Row
  m3 <- matrix( c(1,150, 2,165,3,160,4,162, 5,184, 6,187, 7,190, 8,194, 9,200), nro= 9,
                byrow = TRUE)
  
  colnames(m3) <- c("ID", "Height")  
  m3
  
 # [Roman catholic]  
  m2 [, 1]
  
 #index 6th row 2 column 
  m2 [6,2]
  m2 [, "Height"]
  m2
  
  m2 [3:8, "Height"]
  
  # Data_Frame
  df <- data.frame( country = c("Zambia", "UK", "Brazil", "France", "Morocco", "Japan", "Mexico",
                                "Denmark","New Zealand", "Nigeria"),
                    Mean_temperature = c(32, 8.45, 24.95, 10.70, 17.10, 11.15, 21.00, 6.95, 19.53, 27.00)
  )
  
  df
  class(df)
  str(df)
  dim(df)
  names(df)
  
  #Indexing
  df[1, ]
  df [, 1]
  df$country
  df[1:3, "country"]
  df[1:3, c("country", "Mean_temperature")]
  
  
my_list[1]

#Look at a variable
df$Mean_temperature

#Create a condition
df$Mean_temperature > 20
#Exracting values where condition is true
df$Mean_temperature[ df$Mean_temperature > 20]

df[df$Mean_temperature > 20,]
dim[df$Mean_temperature > 20,] 

df$Mean_temperature > 20, c("country", Mean_temperature)

df[df$county== "Brazil",]

# And
df[df$Mean_temperature >= 10 & df$Mean_temperature <= 20,]

#Or
df[df$Mean_temperature >= 10 | df$Mean_temperature <= 20,]

#Match several countries '%n%' among
df[df$country %in% c("UK", "Brazil", "Nigeria"), ]

#Mean Temp among values >20
mean(df$Mean_temperature[df$Mean_temperature > 20])


