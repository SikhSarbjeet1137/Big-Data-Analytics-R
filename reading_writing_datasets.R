#Practical 3 - Reading and Writing Dataset

students<-c(
  "Rahul,85,20",
  "Raj,75,21",
  "Priya,91,22",
  "Neha,65,20",
  "Kujal,48,21"
)

#Write data to txt file 
writeLines(students,"students.txt")

#Convrt Txt data into Data Frame
student_data<-read.csv(
  "students.txt",
  header=FALSE,
  col.names = c("Name","Marks","Age")
)

print(student_data)

#Now DataFrame to csv

write.csv(
  student_data,
  "student_output.csv",
  row.names = FALSE
)

# Read CSV

csv_data <- read.csv("student_output.csv")

print(csv_data)

#write Data Frame to Excel
library(readxl)
library(writexl)


write_xlsx(
  student_data,"student.xlsx"
)

#Read Excel File
excel_data<-read_excel("student.xlsx")
print(excel_data)


#XML Practical
library(xml2)

root<-xml_new_root("students")
student1<-xml_add_child(root,"student")
xml_add_child(student1,"Name","Rahul")
xml_add_child(student1,"Marks","85")
xml_add_child(student1,"Age","20")

student2<-xml_add_child(root,"student")
xml_add_child(student2,"Name","Rahul")
xml_add_child(student2,"Marks","85")
xml_add_child(student2,"Age","20")


write_xml(root,"students.xml")


#Read XML Files

xml_data<-read_xml("students.xml")
student_nodes<-xml_find_all(xml_data,".//student")

Name<-xml_text(xml_find_all(xml_data,".//student/Name"))
Mark<-as.numeric(xml_text(xml_find_all(xml_data,".//student/Marks")))
Age<-as.numeric(xml_text(xml_find_all(xml_data,".//student/Age")))

xml_student<-data.frame(Name,Mark,Age)
print(xml_student)


top_Student<-subset(xml_student,Mark>80)
print(top_Student)

average_marks<-mean(xml_student$Mark)
print(average_marks)



library(mongolite)
mongo_conn<-mongo(
  collection="Big Data",
  db="BigDataDB",
  url="mongodb://localhost:27017"
)

print(mongo_conn$count())


students<-data.frame(
  Name=c("rahul","Raj","Neha","Kunjal","Priya"),
  Marks=c(85,75,88,95,66),
  Age=c(20,21,22,23,24)
)

mongo_conn$insert(students)

print(mongo_conn$count())

student_data<-mongo_conn$find()
print(student_data)

top_Student<-mongo_conn$find(
  query = '{"Marks":{"$gt":80}}'
)
print(top_Student)

mongo_conn$update(
  query = '{"Name":"rahul"}',
  update = '{"$set":{"MArks":90}}'
)

print(mongo_conn$find(
  query = '{"Name":"rahul"}'
))

mongo_conn$remove(
  query = '{"Name":"rahul"}'
)

print(mongo_conn$count())

mongo_conn$disconnect()



studennts<-data.frame(
  Name = c("Rahul", "Raj", "Priya", "Neha",
           "Kujal", "Aman", "Simran", "Jas"),
  Marks = c(85, 75, 91, 65, 48, 78, 88, 150),
  Attendance = c(90, 85, 95, 80, 60, 88, 92, 75)
)

boxplot(
  studennts$Marks,
  main="Student Marks Box Plot",
  xlab="Students",
  ylab="Marks",
  col="lightblue"
)

outlier<-boxplot.stats(studennts$Marks)$out
print(outlier)


plot(
  studennts$Attendance,
  studennts$Marks,
  main = "Attendence vs Marks",
  xlab="Attend (%)",
  ylab="Marks",
  pch=19,
  col="blue"
)

hist(
  studennts$Marks,
  main = "Distribution of Student Marks",
  xlab="Marks",
  ylab="Frequency",
  col="blue",
  border="Black"
)


sales<-data.frame(
  Product=c("Laptop","Mobile","Tablet","Laptop","Mobile","Tablet","Laptop","Mobile","Tablet"),
  Year=c(2024,2024,2024,2025,2025,2025,2026,2026,2026),
  Sales=c(50,80,30,65,95,40,75,110,55)
)

print(sales)

sales_matrix<-matrix(
  sales$Sales,
  nrow = 3,
  ncol=3
)
rownames(sales_matrix)<-c("Laptop","Mobile","Tablet")
colnames(sales_matrix)<-c("2024","2025","2026")

barplot(
  sales_matrix,
  beside=TRUE,
  main="Product Three Year Sales",
  xlab="Years",
  ylab="Sales",
  col = c("skyblue", "orange", "lightgreen"),
  legend.text = TRUE
)


# MCA Student Result Analysis

mca_students <- data.frame(
  Name = c("Rahul", "Priya", "Raj", "Neha",
           "Aman", "Simran", "Karan", "Jas"),
  Theory = c(75, 90, 55, 68, 40, 82, 60, 95),
  Practical = c(80, 95, 60, 72, 45, 88, 65, 98),
  Class_Performance = c(78, 92, 58, 70, 42, 85, 62, 96),
  Attendance = c(90, 95, 70, 80, 55, 92, 68, 98)
)

print(mca_students)

mca_students$Total<-
  mca_students$Theory+
  mca_students$Practical+
  mca_students$Class_Performance

mca_students$Percentage<-mca_students$Total/3
print(mca_students)


mca_students$Result<-ifelse(
  mca_students$Percentage>=40&
    mca_students$Practical>=40&
    mca_students$Theory>=40,"Pass","Fail"
)

print(mca_students)

plot(
  mca_students$Attendance,
  mca_students$Percentage,
  main = "Mca STudent Attendence Vs Percentage",
  xlab = "Attendence",
  ylab = "Percentage",
  col=blue,
  pch=19
)

average_percentage<-mean(mca_students$Percentage)
average_attendence<-mean(mca_students$Attendance)

cat("Current Batch Average: ",round(average_percentage,2),"%\n")
cat("Current Batch Attendence Average: ",round(average_attendence,2),"%\n")

data(iris)
head(iris)
correlation<-cor(iris$Sepal.Length,
                 iris$Petal.Length)

print(correlation)


coveriance <-cov(iris$Sepal.Length,
                 iris$Petal.Length)
print(coveriance)


iris_numeric<-iris[,1:4]
corelation_matrix<-cor(iris_numeric)
print(corelation_matrix)



library(corrplot)
corrplot(
  corelation_matrix,
  method = "color",
  type="upper",
  addCoef.col = "black",
  tl.col = "black",
  title = "Iris Correlation Matrix",
  mar=c(0,0,2,0)
)

anova_model<-aov(
  Sepal.Length~Species,
  data=iris
)
summary(anova_model)