# washington-ev-analysis
Data analysis on electric vehicle data from Washington State DOL for R final Project

## About the Data
This dataset comes from [data.gov](https://data.gov/) and contains data about electric vehicles registered in the state of Washington. There are 16 columns:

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

17.  `Electric Utility` - This is the electric power retail service territories serving the address of the registered vehicle. All ownership types for areas in Washington are included: federal, investor owned, municipal, political subdivision, and cooperative. If the address for the registered vehicle falls into an area with overlapping electric power retail service territories then a single pipe | delimits utilities of same TYPE and a double pipe || delimits utilities of different types. We combined vehicle address and Homeland Infrastructure Foundation Level Database (HIFLD) (https://gii.dhs.gov/HIFLD) Retail_Service_Territories feature layer using a geographic information system to assign values for this field. Blanks occur for vehicles with addresses outside of Washington or for addresses falling into areas in Washington not containing a mapped electric power retail service territory in the source data.
