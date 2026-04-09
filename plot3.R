#lets use the same bases as plot2.R  


#Question 3: Of the four types of sources indicated by the  (point, nonpoint, onroad, nonroad) variable,
#which of these four sources have seen decreases in emissions from 1999–2008 for Baltimore City? 
#Which have seen increases in emissions from 1999–2008? Use the ggplot2 plotting system to make a plot answer this question.

#Since we need to use ggplot2, the first step is installing the package and importing the library, I commented the install out, but if you don't have it installed, please run it before running the rest of the code.

#install.packages("ggplot2") 
library(ggplot2) #Load the library (make sure you installed it in the console first, else un-comment the line above and install ggplot2


#We still only need NEI, so not creating SCC for this plot.
NEI <- readRDS("summarySCC_PM25.rds") 
NEI_subset <- subset(NEI, fips == "24510") #we still need only Baltimore data, so lets keep this subset in from plot2

#We add a +type to aggregate the data by year and type.
baltimore_type_emissions <- aggregate(Emissions ~ year + type, data = NEI_subset, FUN = sum)

png(filename = "plot3.png", width=480, height = 480, units ="px")

# Assign your ggplot to a variable (e.g., my_plot)
my_plot <- ggplot(baltimore_type_emissions, aes(x = year, y = Emissions, color = type)) +
  geom_line(size = 1) +           
  geom_point(size = 2) +          
  theme_minimal() +               
  labs(title = "PM2.5 Emissions in Baltimore City by Source Type (1999-2008)",
       x = "Year",
       y = "Total Emissions (Tons)",
       color = "Source Type")


print(my_plot) #Couldn't make the PNG without saving the plot to a variable and forcing the print.

dev.off()
