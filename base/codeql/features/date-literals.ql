from date landing
where landing = "1969-07-20".toDate()
select landing.getYear(), landing.getMonth(), landing.getDay()
