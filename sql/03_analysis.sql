--Exploring 
--Goal: answer the business question, where and when do requests fail, and why?
SELECT status,
       COUNT(*) AS requests,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM ride_requests
GROUP BY status
ORDER BY requests DESC;

--Where does it break?
SELECT pickup_point, time_slot,
       COUNT(*) AS requests,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'Trip Completed') / COUNT(*), 1) AS completion_pct,
       COUNT(*) FILTER (WHERE status = 'Cancelled')         AS cancelled,
       COUNT(*) FILTER (WHERE status = 'No Cars Available') AS no_cars
FROM ride_requests
GROUP BY pickup_point, time_slot
ORDER BY completion_pct;
/*
As we saw from the query result (Airport + Evening Rush) have the lowest completion
percentage due to cancelled request and mainly because tehre is no enough drivers
nearby at that time.
And (City + Morning Rush)has the second worst completion percntage due to 
high rate of cancelled request (drivers decline unattractive trips) and 
because there is now enough drivers nearby at that time.
*/

--The demand vs. supply gap per hour
WITH hourly AS (
    SELECT request_hour, pickup_point,
           COUNT(*) AS demand,
           COUNT(*) FILTER (WHERE status = 'Trip Completed') AS supply
    FROM ride_requests
    GROUP BY request_hour, pickup_point
)
SELECT *,
       demand - supply AS gap,
       ROUND(100.0 * (demand - supply) / demand, 1) AS gap_pct
FROM hourly
ORDER BY gap DESC
LIMIT 10;
/*
This query result show and prove the same point but it showing the exact hours
that the gap between demand(requests) and supply(completed requests) happen during  
evening hours with the Airport as a pickup point and also during morning hours with
the City as a picup point.
The main problem happen at the hours (17,18,19,20,21) at the Airport and at the hours
(5,6,7,8,9) in the City, This is the hours and locations where the most riders went unserved.
*/

--Ranking the problem hours
SELECT pickup_point, request_hour,
       COUNT(*) FILTER (WHERE status <> 'Trip Completed') AS failed,
       RANK() OVER (PARTITION BY pickup_point
                    ORDER BY COUNT(*) FILTER (WHERE status <> 'Trip Completed') DESC) AS rank_in_location
FROM ride_requests
GROUP BY pickup_point, request_hour
ORDER BY pickup_point, rank_in_location;

--The worst hours & location combinations by rank 
WITH ranked_requests AS (
    SELECT pickup_point,request_hour,
        COUNT(*) FILTER (WHERE status <> 'Trip Completed') AS failed,
        RANK() OVER (PARTITION BY pickup_point 
		             ORDER BY COUNT(*) FILTER (WHERE status <> 'Trip Completed') DESC) AS rank_in_location
    FROM ride_requests
    GROUP BY pickup_point, request_hour
)
SELECT *
FROM ranked_requests
WHERE rank_in_location = 1 OR rank_in_location =2 OR rank_in_location =3
ORDER BY pickup_point;

