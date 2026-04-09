

#Question 5: How have emissions from motor vehicle sources changed from 1999–2008 in Baltimore City?

#lets use as base plot3, which already filters data by Baltimore and by type.
#motor vehicle is basically "on road" polutions


# Load the library 
library(ggplot2) 

# Load and subset the data
NEI <- readRDS("summarySCC_PM25.rds") 
NEI_subset <- subset(NEI, fips == "24510" & type == "ON-ROAD")

# Aggregate the data by year (we don't need type here since they are all ON-ROAD)
baltimore_vehicle_emissions <- aggregate(Emissions ~ year, data = NEI_subset, FUN = sum)

png(filename = "plot5.png", width=480, height = 480, units ="px")

my_plot <- ggplot(baltimore_vehicle_emissions, aes(x = year, y = Emissions)) +
  geom_line(size = 1, color = "blue") +           
  geom_point(size = 2, color = "blue") +          
  theme_minimal() +               
  labs(title = "Motor Vehicle PM2.5 Emissions in Baltimore City (1999-2008)",
       x = "Year",
       y = "Total Emissions (Tons)")

print(my_plot) 

dev.off()
