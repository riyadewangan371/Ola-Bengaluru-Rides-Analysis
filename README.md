# Ola Bengaluru Ride Bookings Analysis

End-to-end analysis of 103,024 ride bookings in Bengaluru (July 2024)
using Excel, SQL and Power BI.

## Business Questions
- How many bookings are completed, and how many are cancelled?
- Who cancels more, drivers or customers, and why?
- How do vehicle types compare on booking value and distance?
- Which payment methods bring in the most revenue?
- How do customer and driver ratings compare across vehicles?

## Tools
Microsoft Excel | SQL | Power BI

## Dataset
Ola ride bookings for Bengaluru, 1-31 July 2024 (103,024 rows).
Source: "C:\Users\HP\Downloads\Bookings-100000-Rows.xlsx"

## Key Findings
- 62.09% of bookings were completed; the cancellation rate was 28.08%
  (28,933 of 103,024 bookings).
- Driver-initiated cancellations (17.89% of bookings) were higher than
  customer-initiated ones (10.19%). In another 9.83% of bookings,
  no driver was found.
- Top customer cancellation reason: driver not moving towards the
  pickup location (30.24% of customer cancellations).
- Top driver cancellation reason: personal and car-related issues
  (35.49% of driver cancellations).
- Auto rides average about 10 km, versus about 25 km for the other
  vehicle types.
- Cash (54.9%) and UPI (40.4%) make up about 95% of the booking value
  from completed rides.
- Driver and customer ratings are consistent at about 4.0 across
  all vehicle types.

## Dashboard Pages
Overall | Vehicle Type | Revenue | Cancellation | Ratings

## Possible Next Steps
- Look into why drivers cancel for personal and car-related reasons.
- Look at pickup delays, since "driver not moving towards pickup"
  is the top customer complaint.

## Files
- /sql: queries used
  "C:\Users\HP\Downloads\ola_SQL portfolio L.sql"
- /dashboard: PDF report and Power BI file
"C:\Users\HP\Downloads\Ola_Bengaluru_Ride_Bookings_Analysis PDF.pdf"

## Author
Riya Dewangan | LinkedIn: www.linkedin.com/in/riyadewangan2904
