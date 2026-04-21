
CREATE DATABASE SS6B3;
USE SS6B3;

create table users(
    id int primary key auto_increment,
    name varchar(100) not null
);

create table hotel(
    hotel_id int primary key auto_increment,
    user_id int,
    total_get_room int,
    count_get_room int,
    status varchar(100),
    foreign key (user_id) references users(id)
);

insert into users(name)
values
    ('nguyen van a'),
    ('le thi b'),
    ('tran van c'),
    ('dong thi n');

insert into hotel(user_id, total_get_room, count_get_room, status)
values
    (1, 10, 7, 'cancelled'),
    (2, 20, 5, 'cancelled'),
    (3, 15, 15, 'sucess'),
    (4, 8, 3, 'sucess');

SELECT 
    u.id,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN h.status = 'cancelled' THEN 1 ELSE 0 END) AS total_cancel
FROM users u
JOIN hotel h ON u.id = h.user_id
GROUP BY u.id
HAVING 
    COUNT(*) >= 1
    AND SUM(CASE WHEN h.status = 'cancelled' THEN 1 ELSE 0 END) > 5;


