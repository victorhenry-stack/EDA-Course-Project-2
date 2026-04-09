# Question 6: Compare emissions from motor vehicle sources in Baltimore City with 
# Los Angeles County, California. Which city has seen greater changes over time?

library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds") 

#Subset for BOTH cities at the same time AND ON-ROAD type
#The %in% operator checks if the fips matches anything inside the c() list
NEI_subset <- subset(NEI, fips %in% c("24510", "06037") & type == "ON-ROAD")

#Create a new column with readable City names for our legend
NEI_subset$City <- ifelse(NEI_subset$fips == "24510", "Baltimore City", "Los Angeles County")

#Aggregate the data by year AND City
vehicle_emissions <- aggregate(Emissions ~ year + City, data = NEI_subset, FUN = sum)


png(filename = "plot6.png", width = 600, height = 600, units ="px") # had to make it larger for readability

my_plot <- ggplot(vehicle_emissions, aes(x = year, y = Emissions, color = City)) +
  geom_line(size = 1) +           
  geom_point(size = 2) +          
  theme_minimal() +               
  labs(title = "Motor Vehicle PM2.5 Emissions: Baltimore vs. Los Angeles",
       x = "Year",
       y = "Total Emissions (Tons)",
       color = "City")

print(my_plot) 

dev.off()