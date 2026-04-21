-- cach 1 loc tre
select hotel_id
from bookings
group by hotel_id
-- loi
-- khong loc som du lieu completed
-- phai xu ly ca don huy va don loi roi moi loai bo o having gay ton tai nguyen
having sum(case 
            when status = 'completed' then 1 
            else 0 
          end) >= 50
and avg(case 
            when status = 'completed' then total_price 
            else null 
        end) > 3000000;
-- cach 2 loc som toi uu hon
select hotel_id
from bookings
-- dung
-- loc som chi giu lai don completed
where status = 'completed'
group by hotel_id
having count(*) >= 50
and avg(total_price) > 3000000;
-- so sanh
-- cach 1 gom nhieu du lieu khong can thiet gay tang tai cpu va ram
-- cach 2 loc truoc nen nhe hon nhanh hon
-- ket qua
-- cach 2 la toi uu va dung chuan nhat
