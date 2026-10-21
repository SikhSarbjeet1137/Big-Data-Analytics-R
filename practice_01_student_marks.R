Students<-data.frame(
  RollNo=c(101,102,103,104),
  Name=c("Raj","Abhi","Raju","Ram"),
  Semester=c(7,7,7,7),
  sub1=c(45,65,85,98),
  sub2=c(68,85,98,67),
  sub3=c(89,78,85,65)
)

print(Students)

#Searching Student By Roll No

rollno<-103
selected_student<-subset(Students,RollNo == rollno)
print(selected_student)

#Student who pass all three
passed_student<-Students[
  Students$sub1>=50&
  Students$sub2>=50&
  Students$sub3>=50,
]

print(passed_student)

#Total Student who failed in Exam

fail_student<-Students[
  Students$sub1<50&
    Students$sub2<50&
    Students$sub3<50,
]
total_fail<-nrow(fail_student)
cat("Total Fail Student:",total_fail,"\n")

#Student who scored more than 60%

Students$Percentage<-(
  Students$sub1+
  Students$sub2+
  Students$sub3
)/3

above_60<-Students[Students$Percentage>60,]
print(above_60)

#Student who secured maximum marks


Students$Total <- Students$sub1 + Students$sub2 + Students$sub3

max_marks <- max(Students$Total)

topper <- Students[Students$Total == max_marks, ]

print(topper)
