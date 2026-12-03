DROP TABLE IF EXISTS booking;
create table booking (
Date_ date,
Time_ text,
Booking_ID text,
Booking_Status text,
Customer_ID text,
Vehicle_Type text,
Pickup_Location text,
Drop_Location text,
Avg_VTAT decimal,
Avg_CTAT decimal,
Cancelled_Rides_by_Customer INT,
Reason_for_cancelling_by_Customer text,
Cancelled_Rides_by_Driver INT,
Reason_for_cancelling_by_Driver text,
Incomplete_Rides INT,
Incomplete_Rides_Reason text,
Booking_Value_INR DECIMAL,
Ride_Distance_km NUMERIC(10,2),
Driver_Ratings NUMERIC(10,2),
Customer_Rating NUMERIC(10,2)
);

select * from booking;


--1. Retrieve all successful bookings:

CREATE VIEW Successful_Booking AS
SELECT * FROM booking
WHERE booking_status='Successful';

SELECT * FROM Successful_Booking;


--2. Find the average ride distance for each vehicle type:

CREATE VIEW ride_distance_for_each_vehicle_type AS
SELECT vehicle_type,AVG(ride_distance_km) AS Average_Distance
FROM booking
GROUP BY vehicle_type;

SELECT * FROM ride_distance_for_each_vehicle_type;


--3. Get the total number of cancelled rides by customers:

CREATE VIEW cancelled_rides_by_customers AS
SELECT COUNT(*) AS Cancelled_Rides_by_Customers
FROM booking 
WHERE booking_status = 'Cancelled by Customer';

SELECT * FROM cancelled_rides_by_customers;


--4. List the top 5 customers who booked the highest number of rides:

CREATE VIEW Top_5_Customers AS
SELECT customer_id , COUNT(booking_id) AS Total_rides
FROM booking
GROUP BY customer_id 
ORDER BY Total_rides DESC LIMIT 5 ;

SELECT * FROM Top_5_Customers;

--5. Get the number of rides cancelled by drivers due to personal and car-related issues:

CREATE VIEW rides_cancelled_by_drivers_due_to_P_C_issues AS
SELECT COUNT(*) FROM booking
WHERE Reason_for_cancelling_by_Driver = 'Personal & Car related issues' ;

SELECT * FROM  rides_cancelled_by_drivers_due_to_P_C_issues ;


--6. Find the maximum and minimum driver ratings for Prime Sedan bookings:

CREATE VIEW driver_ratings_for_Prime_Sedan AS
SELECT MAX(driver_ratings) AS Max_rating,
	   MIN(driver_ratings) AS Min_rating
FROM booking
WHERE vehicle_type = 'Prime Sedan';

SELECT * FROM driver_ratings_for_Prime_Sedan ;


--7. Retrieve all rides where payment was made using UPI:

CREATE VIEW UPI_Payments AS
SELECT * FROM booking
WHERE Payment_method = 'UPI';

SELECT * FROM UPI_Payments ;


--8. Find the average customer rating per vehicle type:

CREATE VIEW customer_rating_per_vehicle_type AS
SELECT vehicle_type , 
	   AVG(customer_rating) AS average_rating
FROM booking
GROUP BY vehicle_type;

SELECT * FROM customer_rating_per_vehicle_type ;


--9. Calculate the total booking value of rides completed successfully:

CREATE VIEW booking_value_of_rides_completed AS
SELECT SUM(booking_value_inr) AS total_successful_value
FROM booking
WHERE booking_status = 'Successful';

SELECT * FROM booking_value_of_rides_completed ;


--10. List all incomplete rides along with the reason:

CREATE VIEW incomplete_rides_with_reason AS
SELECT booking_id , incomplete_rides_reason
FROM booking 
WHERE incomplete_rides = '0';

SELECT * FROM incomplete_rides_with_reason ;


/o/         