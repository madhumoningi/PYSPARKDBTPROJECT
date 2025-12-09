with customers_data as(
    select customer_id,full_name,city
       from {{source('source_silver','customers')}}
),
vehicles_data as(
    select vehicle_id,vehicle_type,make
       from {{source('source_silver','vehicles')}}
),
drivers_data as(
    select driver_id,driver_rating,full_name
       from {{source('source_silver','drivers')}}
),
trips_data as (
    select trip_id,vehicle_id,customer_id,driver_id,distance_Km,fare_amount
       from {{ref('trips')}}
),
joined_query as(
    select customers_data.customer_id,drivers_data.driver_id,vehicles_data.vehicle_type,vehicles_data.make,trips_data.distance_Km
       from trips_data join customers_data on trips_data.customer_id = customers_data.customer_id
                       join drivers_data on trips_data.driver_id = drivers_data.driver_id
                       join vehicles_data on trips_data.vehicle_id = vehicles_data.vehicle_id


)

select vehicle_type,sum(distance_Km) as Total_Distance
from joined_query
group by vehicle_type
order by Total_Distance desc