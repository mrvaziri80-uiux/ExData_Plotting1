data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";", na.strings = "?", stringsAsFactors = FALSE)
sub_data <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))
dt <- strptime(paste(sub_data$Date, sub_data$Time), format = "%d/%m/%Y %H:%M:%S")
gap <- as.numeric(sub_data$Global_active_power)

png("plot2.png", width = 480, height = 480)
plot(dt, gap, type = "l", xlab = "", ylab = "Global Active Power (kilowatts)")
dev.off()
