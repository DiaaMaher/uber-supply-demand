--Saving reusable logic as view
CREATE OR REPLACE VIEW vw_hourly_demand_supply AS
SELECT request_hour, pickup_point,
       COUNT(*) AS demand,
       COUNT(*) FILTER (WHERE status = 'Trip Completed')         AS completed,
       COUNT(*) FILTER (WHERE status = 'Cancelled')              AS cancelled,
       COUNT(*) FILTER (WHERE status = 'No Cars Available')      AS no_cars
FROM ride_requests
GROUP BY request_hour, pickup_point;



SELECT * FROM vw_hourly_demand_supply ORDER BY request_hour, pickup_point;