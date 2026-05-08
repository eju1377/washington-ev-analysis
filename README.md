# washington-ev-analysis
Data analysis on electric vehicle data from Washington State DOL for R final Project

## About the Data
I found the [Electric Vehicle Population](https://catalog.data.gov/dataset/electric-vehicle-population-data?from_hint=eyJzb3J0IjoicG9wdWxhcml0eSJ9) Data on [data.gov](https://data.gov/) and contains data about electric vehicles registered in the state of Washington. There are 16 columns:

1. `VIN (1-10)` - The 1st 10 characters of each vehicle's Vehicle Identification Number (VIN).

2. `County` - This is the geographic region of a state that a vehicle's owner is listed to reside within. Vehicles registered in Washington state may be located in other states.

3. `City` - The city in which the registered owner resides.

4. `State` - This is the geographic region of the country associated with the record. These addresses may be located in other states.

5.  `Postal Code` - The 5 digit zip code in which the registered owner resides.

6.  `Model Year` - The model year of the vehicle, determined by decoding the Vehicle Identification Number (VIN).

7.  `Make` - The manufacturer of the vehicle, determined by decoding the Vehicle Identification Number (VIN).

8.  `Model` - The model of the vehicle, determined by decoding the Vehicle Identification Number (VIN).

9.  `Electric Vehicle Type` This distinguishes the vehicle as all electric or a plug-in hybrid.

10.  `Clean Alternative Fuel Vehicle (CAFV) Eligibility` - This categorizes a vehicle as a Clean Alternative Fuel Vehicle (CAFV) based on the fuel and electric-only range requirements in House Bill 2042 as passed during
the 2019 legislative session.
12.  `Electric Range` - Describes how far a vehicle can travel purely on its electric charge.

13.  `Legislative District` - The specific section of Washington State that the vehicle's owner resides in, as represented in the state legislature.

14.  `DOL Vehicle ID` - Unique number assigned to each vehicle by Department of Licensing for identification purposes.

15.  `Vehicle Location` - The center of the ZIP Code for the registered vehicle.

16.  `Electric Utility` - This is the electric power retail service territories serving the address of the registered vehicle. All ownership types for areas in Washington are included: federal, investor owned, municipal,   political subdivision, and cooperative. If the address for the registered vehicle falls into an area with overlapping electric power retail service territories then a single pipe | delimits utilities of same TYPE and a double pipe || delimits utilities of different types. We combined vehicle address and Homeland Infrastructure Foundation Level Database (HIFLD) Retail_Service_Territories feature layer using a geographic information system to assign values for this field. Blanks occur for vehicles with addresses outside of Washington or for addresses falling into areas in Washington not containing a mapped electric power retail service territory in the source data.

17.  `2020 Census Tract` - The census tract identifier is a combination of the state, county, and census tract codes as assigned by the United States Census Bureau in the 2020 census, also known as Geographic Identifier (GEOID). 


## Cleaning the Data
I removed any duplicate rows and checked for null values. There were 739 null values in the data. The following columns contained null values:
* `Postal Code` - 12 null
* `Electric Range` - 12 null
* `Legislative District` - 703 null
* `2020 Census Tract` - 12 null

I removed the records that were located outside of Washington and this removed the majority of the null values. Only these nulls remain:

* `Electric Range` - 12 null
* `Legislative District` - 1 null


## Exploratory Data Analysis
I took a summary of the `Electric Range` and noticed that the Minimum, 1st Quartile, and Median were all 0. With some futher analysis, I found that over half of the registered electric vehicles had a recorded range of 0. This is because the battery ranges of many vehicles have not been researched, mostly those manufactured during the past 5 years. I then generated a chart that showed the distribution of range without vehicles with a range of 0. 
<img width="606" height="383" alt="image" src="https://github.com/user-attachments/assets/c2b37a80-91fc-420c-83fe-cb1855a6e832" />
There seems to be 2 clusters of ranges. My hypothesis was that it was due to 2 vehicle types, Battery Electric Vehicles (BEVs) and Plug-in Hybrid Electric Vehicles (PHEVs), being recorded in the data.

## T-Test BEV vs. PHEV ranges
H<sub>0</sub>: there is no significant difference between the ranges of BEVs and PHEVs.

H<sub>1</sub>: There is a significant difference between the ranges of BEVs and PHEVs.

The results of the T-Test have a p-value of less than 0.05 so we reject the null hypothesis, meaning that there is a significant difference between the ranges of the vehicle types. There is a difference of 8.7 between the average ranges. 

## BEV vs. PHEV
I wanted to explore the differences between the vehicle types. 80% of the vehicles are BEVs and 20% are PHEVs. I then created a plot that shows the top 10 Makes for each type.
<img width="846" height="388" alt="image" src="https://github.com/user-attachments/assets/ac61da94-e3ba-4125-981c-9002dd7f150c" />
This shows that Tesla dominates the BEV market in Washington, while many different Makes hold a piece of the PHEV market, although Toyota has the highest share. 

## Top 5 Models
<img width="710" height="435" alt="image" src="https://github.com/user-attachments/assets/1fc539e3-758a-4c8d-abc7-a637f5dd0704" />
This shows that 3 of the top 5 models are made by Tesla. 
