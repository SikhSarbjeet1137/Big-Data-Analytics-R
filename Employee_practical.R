library(readxl)
library(writexl)

employee_personal<-data.frame(
  Emp_id=c(101,102,103,104,105),
  Name = c("Rahul", "Priya", "Raj", "Neha", "Aman"),
  Age=c(25,62,30,23,32)
  )

write_xlsx(employee_personal,"Employee_personal.xlsx")

#Employee Official Details

employee_official<-data.frame(
  Emp_id=c(101,102,103,104,105),
  Joinind_date=c("2020-01-15", "2018-06-10", "2019-03-20",
                 "2022-07-01", "2017-09-12"),
  Salary=c(30000,25000,36000,58888,68888),
  Increment=c(5000,1000,8000,6000,3000)
)

write_xlsx(employee_official,"employee_official.xlsx")


personal_Data<-read_excel("Employee_personal.xlsx")
official_Data<-read_excel("employee_official.xlsx")

employee_data<-merge(
  personal_Data,official_Data,by="Emp_id"
)
print(employee_data)


employee_data$Joinind_date<-as.Date(
  employee_data$Joinind_date
)
employee_data$Experience<-floor(as.numeric(
  Sys.Date()-employee_data$Joinind_date
)/365.25
)

print(employee_data[,c("Emp_id","Name","Joinind_date","Experience")])

employee_data$Promotion_Status<-ifelse(
  employee_data$Experience>=5 &
    employee_data$Increment>=3000,
  "Eligible","Not Eligible"
)

print(employee_data[,c(  "Name", "Experience", "Increment", "Promotion_Status")])

write_xlsx(
  employee_data,
  "employee_promotion_report.xlsx"
)

print("Employee promotion report saved successfully!")