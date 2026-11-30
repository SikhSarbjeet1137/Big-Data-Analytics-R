# PRACTICAL 4 - PATIENT HEALTH MANAGEMENT USING MONGODB

library(mongolite)

# Connect to separate database and collection
patient_db <- mongo(
  collection = "patient_records",
  db = "PatientHealthDB",
  url = "mongodb://localhost:27017"
)

# Patient information
patients <- data.frame(
  Patient_ID = c(201, 202, 203, 204, 205),
  Name = c("Rahul", "Priya", "Aman", "Neha", "Raj"),
  Age = c(25, 30, 45, 35, 50),
  Weight = c(70, 55, 90, 65, 85),
  Height = c(1.75, 1.60, 1.70, 1.65, 1.72),
  BP = c(120, 110, 150, 125, 145),
  Cholesterol = c(180, 160, 240, 190, 230)
)

# Calculate BMI
patients$BMI <- patients$Weight / (patients$Height ^ 2)

# BMI category
patients$BMI_Category <- ifelse(
  patients$BMI < 18.5, "Underweight",
  ifelse(patients$BMI < 25, "Normal",
         ifelse(patients$BMI < 30, "Overweight", "Obese"))
)

# Health screening
patients$Health_Status <- ifelse(
  patients$BP >= 140 | patients$Cholesterol >= 200,
  "Needs Medical Review",
  "No Flag"
)

# Insert patient records
patient_db$insert(patients)

# Display all records
print(patient_db$find())

# Search patient by ID
patient_id <- as.numeric(readline("Enter Patient ID: "))

search_query <- paste0(
  '{"Patient_ID":', patient_id, '}'
)

print(patient_db$find(query = search_query))

# Find patients needing medical review
print(patient_db$find(
  query = '{"Health_Status":"Needs Medical Review"}'
))

# Update patient blood pressure
update_id <- as.numeric(readline("Enter Patient ID to update: "))
new_bp <- as.numeric(readline("Enter new BP: "))

update_query <- paste0('{"Patient_ID":', update_id, '}')

update_data <- paste0('{"$set":{"BP":', new_bp, '}}')

patient_db$update(
  query = update_query,
  update = update_data
)

# Display updated records
print(patient_db$find())

# Disconnect
patient_db$disconnect()