<!-- Users table -->

The Users table stores essential information about each user. A unique user_id is automatically generated as the primary key. The table requires a name, email, password, and phone for every entry. The email field is enforced as unique to prevent duplicate accounts. The role column is restricted to either Admin or Customer, ensuring valid user roles only.


<!-- Vehicles table -->

The Vehicles table keeps information about each vehicle. Every vehicle gets a unique vehicle_id automatically. The table stores the vehicle’s name, type (only car, bike, or truck), model, and a unique registration_number. It also records the rental_price and the status of the vehicle, which can only be available, rented, or maintenance.


<!-- Bookings table -->

The Bookings table stores information about each rental booking. Every booking gets a unique booking_id automatically. It connects to a user_id from the Users table and a vehicle_id from the Vehicles table. Each booking must have a start_date and end_date. The status shows the booking stage, which can only be pending, confirmed, completed, or cancelled. The total_cost records the full rental price for that booking.


This query shows booking details together with the customer’s name and the vehicle’s name. It takes data from the Bookings table and connects it to the Users table (to get the customer name) and the Vehicles table (to get the vehicle name) using INNER JOIN. The result includes the booking ID, customer name, vehicle name, start date, end date, and booking status.

<!-- Ans==1-->
This query shows booking information together with the customer’s name and the vehicle’s name. It takes data from the Bookings table and joins it with the Users table (to get the customer name) and the Vehicles table (to get the vehicle name). The result includes the booking ID, customer name, vehicle name, start date, end date, and booking status.

<!-- Ans==2 -->
This query finds all vehicles that have never been booked. It selects details like the vehicle ID, name, type, model, registration number, rental price, and status from the Vehicles table. The NOT EXISTS part checks the Bookings table to make sure there is no booking record for that vehicle.

<!-- Ans==3 -->
This query shows all vehicles that are cars and currently available. It selects details such as the vehicle ID, name, type, model, registration number, rental price, and status from the Vehicles table.

<!-- Ans==4 -->
This query shows vehicles that have been booked more than two times. It takes data from the Vehicles table and joins it with the Bookings table. For each vehicle, it counts the total number of bookings using COUNT. The GROUP BY makes sure the count is done per vehicle, and the HAVING condition filters the result so only vehicles with more than two bookings are displayed.