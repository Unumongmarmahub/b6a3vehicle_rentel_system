
select
  users.name as customer_name,
  vehicles.vehicle_name,
  bookings.booking_id,
  bookings.start_date,
  bookings.end_date
from
  bookings
  inner join users on bookings.user_id = users.user_id
  inner join vehicles on bookings.vehicle_id = vehicles.vehicle_id;



select
  *
from
  vehicles v
where
  not exists (
    select
      1
    from
      bookings b
    where
      b.vehicle_id = v.vehicle_id
  );



select
  *
from
  vehicles
where
  vehicle_type = 'car'
  and availability_status = 'available';



select
  vehicles.vehicle_name,
  count(bookings.booking_id) AS total_bookings
from
  bookings
  inner join vehicles on bookings.vehicle_id = vehicles.vehicle_id
group by
  vehicles.vehicle_name
having
  count(bookings.booking_id) > 2;