# SECTION 2
# PRACTICAL 1 - STUDENT EXAMINATION MANAGEMENT

# Create student dataset
students <- data.frame(
  Roll_No = c(101, 102, 103, 104, 105),
  Name = c("Rahul", "Priya", "Aman", "Neha", "Raj"),
  Semester = c(5, 5, 5, 5, 5),
  Python = c(85, 45, 70, 90, 55),
  Java = c(80, 40, 75, 85, 60),
  R = c(90, 35, 65, 95, 50)
)

# Display all students
print(students)

# Calculate total and average
students$Total <- rowSums(students[, 4:6])
students$Average <- rowMeans(students[, 4:6])

# Pass or Fail
students$Result <- ifelse(
  students$Python >= 40 &
    students$Java >= 40 &
    students$R >= 40,
  "Pass", "Fail"
)

# Search student by Roll Number
roll <- as.numeric(readline("Enter Roll Number: "))

print(subset(students, Roll_No == roll))

# Display students who passed
print(subset(students, Result == "Pass"))

# Count failed students
cat("Failed Students:", sum(students$Result == "Fail"), "\n")

# Students scoring above 60%
print(subset(students, Average > 60))

# Find topper
topper <- students[which.max(students$Total), ]

cat("Topper Details:\n")
print(topper)