

#Question 4: Across the United States, how have emissions from coal combustion-related sources changed from 1999–2008?

NEI <- readRDS("summarySCC_PM25.rds") 
SCC <- readRDS("Source_Classification_Code.rds") #finally we need this.


#so NEI is storing the data from coal combustion as a number, and we need SCC to help us make sense of those numbers.

#Search the dictionary (SCC)
# We search the EI.Sector column for "coal" AND "comb" 
# ignore.case = TRUE makes sure we catch "Coal", "COAL", or "coal"
is_coal_comb <- grepl("coal", SCC$EI.Sector, ignore.case = TRUE) &  grepl("comb", SCC$EI.Sector, ignore.case = TRUE)

# Extract the master list of ID codes
# We use our true/false search results to pull just the SCC codes we need
coal_comb_codes <- SCC[is_coal_comb, "SCC"]

# Filter the NEI dataset
# The %in% operator tells R: "Keep this row only if its SCC code is IN our master list"
coal_subset_NEI <- subset(NEI, SCC %in% coal_comb_codes)


#now we aggregate the data as we did in previous plots.
yearly_coal_emissions <- aggregate(Emissions ~ year, data = coal_subset_NEI, FUN = sum) 

png(filename = "plot4.png", width=480, height = 480, units ="px")


plot(x = yearly_coal_emissions$year, 
     y = yearly_coal_emissions$Emissions / 1000, 
     type = "b", 
     xlab = "Year", 
     ylab = "Emissions (Thousands of Tons)", 
     main = "Total Coal Emissions in the US (1999-2008)")

dev.off()