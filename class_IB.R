dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")
data<-read.csv(file.choose())


str(data)
data$gender <- as.factor(data$gender)
data$diagnosis <- as.factor(data$diagnosis)
data$smoker <- as.factor(data$smoker)
data$smoker_num <- ifelse(data$smoker =="Yes", 1, 0)
View(data)

write.csv(data, file = "clean_data/patient_info_clean.csv")

save.image(file = "Yasmine_Adel_Class_Ib_Assignment.RData")
