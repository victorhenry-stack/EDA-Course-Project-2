# I had to comment out all the intermediate steps before the final plot because of a Jammed Graphics Device
# 1. Creating Variables to work with the data, provided in the course 

NEI <- readRDS("summarySCC_PM25.rds") #Reads the summarySCC_pm25.rds file and assigns it to the variable NEI
SCC <- readRDS("Source_Classification_Code.rds")  #Reads the Source_Classification_Code.rds file and assigns it to the variable SCC


#2. Plot 1: The Goal: Make a base R plot showing the total PM2.5 emission from all sources for each of the years 1999, 2002, 2005, and 2008.
# For this we will need to aggregate the total PM2.5 emissions by year.

yearly_total_emissions <- aggregate(Emissions ~ year, data = NEI, FUN = sum) 
# Creates a variable called yearly_total_emissions, where we sum the data from NEI, and distribute it with emissions as a function of year)
#plot(yearly_total_emissions)

# So now we have a scatter plot with 4 data points (1999, 2002, 2005, and 2008) Emissions as Y-axis, year as x-axis
#but the scale of the Y-axis is unreadable, lets just simplify the number with a division

#plot(x = yearly_total_emissions$year, y = yearly_total_emissions$Emissions / 1000000)

#looks better, lets just format the plot now, lets connect the dots with type="b", and ad Labels and a Title.

#plot(x = yearly_total_emissions$year, y = yearly_total_emissions$Emissions / 1000000, type = "b", xlab = "Year", ylab = "Emissions (Millions of Tons)", main = "Total PM2.5 Emissions in the US (1999-2008)")

#ok, looks good, lets now open the graph device to save the plot

png(filename = "plot1.png", width=480, height = 480, units ="px")
plot(x = yearly_total_emissions$year, 
     y = yearly_total_emissions$Emissions / 1000000, 
     type = "b", 
     xlab = "Year", 
     ylab = "Emissions (Millions of Tons)", 
     main = "Total PM2.5 Emissions in the US (1999-2008)")
dev.off()
