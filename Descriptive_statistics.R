# ==========================================
# Practical 2 - Descriptive Statistics
# ==========================================

# 1. Summary
# 2. Data Frame
# 3. Subset
# 4. CSV Reading
# 5. Normalization
# 6. Visualization
# ==========================================


marks<-c(85,72,91,65,48,78,88,55,69,95)
summary(marks)


#Lets Try With Data Frame

students<-data.frame(
  Name=c("Rahul","Raj","Priya","Neha","Kunjal"),
  Maths=c(85,75,95,35,64),
  Python=c(78,82,95,70,45),
  Java=c(80,76,89,68,50)
)
print(students)

#Summary Of Student
summary(students)

#Subset and Student with the marks greater than 60

#Example 1:

student_above_60<-subset(students,Marks>60)
print(student_above_60)

#Example 2 (We Need to add column Result For this Example)

selected_student<-subset(students,Result="Pass")


#Reading CSV File

Student_data<-read.csv("students.csv")
print(Student_data)

summary(Student_data)

#For Particular Subject Analysis 
mean(Student_data$Maths)
median(Student_data$Maths)
min(Student_data$Maths)
max(Student_data$Maths)

#Top Student in Any Subject
subset(Student_data,Maths>=80)

#Data Normalization

normalize <- function(x){
  (x-min(x))/(max(x)-min(x))
}

Student_data$Maths<-normalize(Student_data$Maths)
Student_data$Python<-normalize(Student_data$Python)
Student_data$Java<-normalize(Student_data$Java)

print(Student_data)

#Basic Plot 

plot(
  Student_data$Maths,
  type = "o",
  main = "Student Maths Marks",
  xlab="Student",
  ylab="Marks"
)

#Bar Plot 

barplot(
  Student_data$Maths,
  names.arg = Student_data$Name,
  main = "Maths Marks",
  xlab = "Students",
  ylab = "Marks"
)

#Box Plot
boxplot(
  Student_data[, c("Maths", "Python", "Java")],
  main = "Marks Distribution",
  ylab = "Marks"
)

#Scatter Plot
plot(
  Student_data$Maths,
  Student_data$Python,
  main="Maths Vs Python Marks",
  xlab = "Maths Marks",
  ylab = "Python Marks",
  pch=19
)

#Outlier Detection
boxplot(Student_data$Maths,main="Maths Marks")

#Actual Outlier VAlue
boxplot.stats(Student_data$Maths)$out

boxplot.stats(Student_data$Python)$out

boxplot.stats(Student_data$Java)$out

#HistoGram For any Subject

hist(
  Student_data$Maths,
  main = "Distribution Of Maths Marks",
  xlab = "MAths Marks",
  ylab = "Frequency",
  breaks = 5
)

# Subject-wise Average Marks

average_marks <- c(
  Maths = mean(Student_data$Maths),
  Python = mean(Student_data$Python),
  Java = mean(Student_data$Java)
)

#Barplot

barplot(
  average_marks,
  main = "Average Marks by Subject",
  xlab = "Subjects",
  ylab = "Average Marks"
)

result_count<-table(Student_data)
pie(
  result_count,
  main = "Student Result Distribution"
)
