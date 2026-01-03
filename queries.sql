select
  booking_id,
  name,
  vehicle_name,
  start_date,
  end_date,
  booking_status
from
  bookings
  join users on bookings.user_id = users.user_id
  join vehicles on bookings.vehicle_id = vehicles.vehicle_id;

select
  *
from
  vehicles
where
  status <> 'rented';

select
  *
from
  vehicles
where
  status = 'available'
  and
type
  = 'car';

select
  vehicle_name,
  count(vehicle_name)
from
  bookings
  join vehicles on bookings.vehicle_id = vehicles.vehicle_id
group by
  vehicle_name
having
  count(vehicle_name) > 3;