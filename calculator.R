#R Calculator Application
a<-20
b<-10

addition<-a+b
subtraction<-a-b
multiplication<-a*b
division<- a/b

print(addition)
print(subtraction)
print(multiplication)
print(division)

# This is a comment

# Calculator Style Program

num1 <-25
num2<-5
addition <-num1+num2
subtraction<-num1-num2
multiplication <-num1 * num2
division <- num1/num2

cat("Addition",addition,"\n")
cat("Subtraction",subtraction,"\n")
cat("Multiplication",multiplication,"\n")
cat("Division",division,"\n")

#Creating Vectors
student_name<-c("Rahul","Raj","Priya","Neha","Kujal")
marks<-c(85,75,91,65,48)
age<-c(20,21,22,20,21)

print(student_name)
print(marks)
print(age)

students <- data.frame(
  Name = student_name,
  Marks = marks,
  Age = age
)

print(student)

#Lets Add New Column of Pass and Fail
students$Result<-ifelse(students$Marks >=50,"Pass","Fail")
print(students)

#Change Data Frame Name
student_data<-students
print(student_data)

#Specific student
student_data[student_data$Name=="Raj",]

#60+ marks Student
student_data[student_data$Marks>60,]

#Condition based output with new colum
student_data$Grade <- ifelse(
  student_data$Marks >= 80, "A",
  ifelse(student_data$Marks >= 60, "B",
         ifelse(student_data$Marks >= 50, "C", "F"))
)

print(student_data)

print(student_data)
