# PRACTICAL 3 - EMPLOYEE MANAGEMENT USING EXCEL

library(writexl)
library(readxl)

# Personal Information
personal <- data.frame(
  Employee_ID = c(101, 102, 103, 104, 105),
  Name = c("Rahul", "Priya", "Aman", "Neha", "Raj"),
  Age = c(25, 28, 30, 27, 32),
  Department = c("IT", "HR", "IT", "Finance", "IT")
)

# Official Information
official <- data.frame(
  Employee_ID = c(101, 102, 103, 104, 105),
  Joining_Date = as.Date(c(
    "2020-01-10", "2019-05-15", "2022-03-20",
    "2018-07-12", "2021-02-01"
  )),
  Salary = c(40000, 50000, 35000, 60000, 45000),
  Increment = c(6000, 3000, 7000, 8000, 2000)
)

# Write separate Excel worksheets
write_xlsx(
  list(
    Personal = personal,
    Official = official
  ),
  "employee_data.xlsx"
)

# Read both worksheets
personal_data <- read_excel(
  "employee_data.xlsx",
  sheet = "Personal"
)

official_data <- read_excel(
  "employee_data.xlsx",
  sheet = "Official"
)

# Merge both datasets
employee <- merge(
  personal_data,
  official_data,
  by = "Employee_ID"
)

# Calculate experience
employee$Experience <- as.numeric(
  difftime(Sys.Date(), employee$Joining_Date, units = "days")
) / 365.25

# Promotion eligibility
employee$Promotion <- ifelse(
  employee$Experience >= 5 &
    employee$Increment >= 5000,
  "Eligible",
  "Not Eligible"
)

# Display employee report̥
print(employee)

# Eligible employees
print(subset(employee, Promotion == "Eligible"))

# Save final report
write_xlsx(employee, "employee_report.xlsx")