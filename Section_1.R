#Section 1 -R As Calculator Application
#1 Mathematical function

print(10+20)
print(sqrt(64))
print(abs(-25))
print(round(12.598,2))
print(max(10,20,30))
print(min(10,20,30))
num1 <- as.numeric(readline("Enter first number: "))
num2 <- as.numeric(readline("Enter second number: "))

cat("Addition:", num1 + num2, "\n")
cat("Subtraction:", num1 - num2, "\n")
cat("Multiplication:", num1 * num2, "\n")

if (num2 != 0) {
  cat("Division:", num1 / num2, "\n")
} else {
  cat("Division not possible\n")
}

#Create Vector

roll_no<-c(101,102,103,104,105)
name <- c("Rahul", "Raj", "Priya", "Neha", "Aman")

marks <- c(85, 45, 91, 65, 55)

age <- c(20, 21, 22, 20, 21)

# Display vectors

print(roll_no)
print(name)
print(marks)
print(age)

#Create Data Frame

student<-data.frame(
  Roll_No=roll_no,
  Name=name,
  Marks=marks,
  Age=age
  
)
print(student)

#Assign rename data Frame 
student_data<-student
print(student_data)

#Add Result column
student_data$Result<-ifelse(student_data$Marks >=50,"PASS","FAIL")
print(student_data)

# Assign Grades

student_data$Grade <- ifelse(
  student_data$Marks >= 75, "Distinction",
  ifelse(
    student_data$Marks >= 60, "First Class",
    ifelse(
      student_data$Marks >= 50, "Pass",
      "Fail"
    )
  )
)

print(student_data)

adove_60<-subset(Student_data,Marks>60)
print(above_60)

# SECTION - DATA FRAME OPERATIONS AND CONDITIONS

#Display student data
print(student_data)

#Access Individual columns
print(student_data$Name)
print(student_data$Marks)

#Access specific rows
print(student_data[1,])
print(student_data[1:3,])

#Update marks
student_data$Marks[student_data$Name=="Rahul"]<-95

#Add new column
student_data$Attendence<-c(80,75,92,60,78)

#Apply condition
student_data$Result<-ifelse(student_data$Marks>=50 & student_data$Attendence>=75,
                            "PASS","FAIL")
#Display updated data
print(student_data)

#Find students with marks above 60
print(subset(student_data,Marks>60))

#Find student who passed
print(subset(student_data,Result=="PASS"))

# SECTION - DESCRIPTIVE STATISTICS

#Summary of student data
summary(student_data)

#Mean,median,minimum and maximum
mean(student_data$Marks)
max(student_data$Marks)
min(student_data$Marks)
median(student_data$Marks)

#Standard deviation and variance
sd(student_data$Marks)
var(student_data$Marks)

#count student
nrow(student_data)

#student scoring above 60

above_60<-subset(student_data,Marks>60)
print(above_60)

#Student who passed
passed_student<-subset(student_data,Result=="PASS")
print(passed_student)

#Number of failed students
failed_count<-sum(student_data$Result=="FAIL")
print(failed_count)

# SECTION - DATA NORMALIZATION

# Min-Max Normalization
min_marks<-min(student_data$Marks)
max_marks<-max(student_data$Marks)

student_data$Normalized_Marks<-(student_data$Marks-min_marks)/(max_marks-min_marks)
print(student_data)

# SECTION - GRAPHICAL REPRESENTATION
#Bar plot
barplot(student_data$Marks,
        names.arg = student_data$Name,
        main = "Student MArks",
        xlab = "Student",
        ylab="Marks",
        col = "yellow",
        ylim = c(0,100)
        )


#Histogram
hist(student_data$Marks,
     main = "Marks Distribution",
     xlab = "Marks",
     col="grey",
     xlim = c(0,100))

#BOX Plot
boxplot(student_data$Marks,
        main="Student MArks Boxplot",
        ylab="Marks",
        col="yellow")

#Scatter Plot
plot(student_data$Age,
     student_data$Marks,
     main = "Age vs Marks",
     xlab="Age",
     ylab = "Marks",
     col="red",
     pch=19)

# SECTION - THREE YEAR SALES ANALYSIS

# Create sales dataset

sales<-data.frame(
  Product = c("Laptop", "Mobile", "Tablet", "Keyboard"),
  Year_2024 = c(50, 80, 40, 60),
  Year_2025 = c(65, 90, 55, 70),
  Year_2026 = c(75, 100, 60, 85)
)
print(sales)

sales_matrix<-as.matrix(sales[,2:4])
rownames(sales_matrix)<-sales$Product

barplot(
  sales_matrix,
  beside = TRUE,
  col = c("yellow","grey","black"),
  main = "Product sales - 2024-2026",
  xlab = "Products",
  ylab="Sales",
  legend.text = colnames(sales_matrix)
)

#Total sales for each year
print(colSums(sales_matrix))

#Total sales for each Product
sales$Totalsales<rowsum(sales_matrix)
print(sales)

#Highest selling product
print(sales[which.max(sales$Total_Sales),])


# SECTION - MCA STUDENT RESULT ANALYSIS

# Student performance dataset
mca <- data.frame(
  Name = c("Rahul", "Priya", "Aman", "Neha", "Raj"),
  Theory = c(75, 85, 45, 65, 90),
  Practical = c(80, 90, 50, 70, 95),
  Class_Performance = c(70, 85, 55, 60, 90),
  Attendance = c(85, 95, 60, 75, 98)
)

# Calculate overall performance
mca$Average <- rowMeans(mca[, 2:5])

# Result classification
mca$Result <- ifelse(mca$Average >= 50, "Pass", "Fail")

print(mca)

# Find highest performing student
print(mca[which.max(mca$Average), ])

# Find failed students
print(subset(mca, Result == "Fail"))

# Batch average
batch_average <- mean(mca$Average)
print(batch_average)

# Visualize student performance
barplot(
  mca$Average,
  names.arg = mca$Name,
  main = "MCA Student Performance",
  xlab = "Students",
  ylab = "Average Performance",
  col = "yellow",
  ylim = c(0, 100)
)

# Compare theory and practical marks
plot(
  mca$Theory,
  mca$Practical,
  main = "Theory vs Practical",
  xlab = "Theory Marks",
  ylab = "Practical Marks",
  col = "blue",
  pch = 19
)
# SECTION - CORRELATION AND COVARIANCE

# Use built-in iris dataset
data(iris)

# Display dataset
head(iris)

# Correlation between numeric columns
cor(iris[, 1:4])

# Covariance between numeric columns
cov(iris[, 1:4])

# Correlation of two variables
cor(iris$Sepal.Length, iris$Petal.Length)

# Correlation plot
install.packages("corrplot")  # Run only if not installed
library(corrplot)

correlation_matrix <- cor(iris[, 1:4])

corrplot(
  correlation_matrix,
  method = "color",
  addCoef.col = "black",
  tl.col = "black"
)

# SECTION - ANOVA

# Compare Sepal Length across flower species
anova_model <- aov(Sepal.Length ~ Species, data = iris)

# Display ANOVA result
summary(anova_model)

