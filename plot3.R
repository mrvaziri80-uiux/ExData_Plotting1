data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";", na.strings = "?", stringsAsFactors = FALSE)
sub_data <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))
dt <- strptime(paste(sub_data$Date, sub_data$Time), format = "%d/%m/%Y %H:%M:%S")

png("plot3.png", width = 480, height = 480)
plot(dt, as.numeric(sub_data$Sub_metering_1), type = "l", col = "black", xlab = "", ylab = "Energy sub metering")
lines(dt, as.numeric(sub_data$Sub_metering_2), col = "red")
lines(dt, as.numeric(sub_data$Sub_metering_3), col = "blue")
legend("topright", legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"), lty = 1)
dev.off()
