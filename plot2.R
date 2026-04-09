#lets use the same bases as plot1.R  
#Question 2: Have total emissions from PM2.5 decreased in the Baltimore City, Maryland (fips == "24510") from 1999 to 2008?
#lets start correcting a small "mistake" I made in plot1, by calling str(NEI) we see we won't need to use SCC for now, so lets not create this variable yet

NEI <- readRDS("summarySCC_PM25.rds") #Reads the summarySCC_pm25.rds file and assigns it to the variable NEI

#lets create a subset of NEI that filters the dataset to contain only data from Baltimore City (fips = 24510)

NEI_subset <- subset(NEI, fips == "24510")

#now similar to plot1, we need to create a variable with the data to be worked with
baltimore_yearly_total_emissions <- aggregate(Emissions ~ year, data = NEI_subset, FUN = sum) 

# we can run the same code as before, just updating the "main" from US to Baltimore City, Maryland and adjusting the y-axis
png(filename = "plot2.png", width=480, height = 480, units ="px")
plot(x = baltimore_yearly_total_emissions$year, 
     y = baltimore_yearly_total_emissions$Emissions, 
     type = "b", 
     xlab = "Year", 
     ylab = "Emissions (Tons)", 
     main = "Total PM2.5 Emissions in Baltimore City, Maryland (1999-2008)")
dev.off()
