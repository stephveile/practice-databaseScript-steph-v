start transaction;

drop table if exists users;
drop table if exists shops;
drop table if exists entries;

create table users (
 id int not null primary key auto_increment,
 username varchar(25) not null,
 email varchar(100) not null
);

create table shops (
 id int not null primary key auto_increment,
 shop_name varchar(100) not null,
 address varchar(100) not null,
 phone varchar(10) not null,
 shop_hours varchar(100) not null
);

create table entries (
 id int not null primary key auto_increment,
 user_id int not null references users(id),
 shop_id int not null references shops(id),
 drink_order varchar(50) not null,
 rating int not null,
 review text not null,
 would_recommend boolean not null,
 time_marker timestamp not null default current_timestamp
);

insert into users (username, email) values ('Lizzie', 'wizzy@test.com');
insert into users (username, email) values ('Arthur', 'arthurburrito@test.com');
insert into users (username, email) values ('Coraline', 'cinnaswirl@test.com');
insert into users (username, email) values ('Mae', 'maemae@test.com');

insert into shops (shop_name, address, phone, shop_hours) values ('Blueprint Coffee', '4206 Watson Rd, St. Louis, MO 63109', '3142666808', 'Sunday - Saturday 8:00am - 4:00pm');
insert into shops (shop_name, address, phone, shop_hours) values ('Sump Coffee', '3700 S Jefferson Ave, St. Louis, MO 63118', '9174125670', 'Sunday - Saturday 7:15am - 2:30pm');
insert into shops (shop_name, address, phone, shop_hours) values ('Coffeestamp', '2511 S Jefferson Ave, St. Louis, MO 63104', '3147978113', 'Monday - Saturday 7:00am - 2:30pm, Sunday 8:00am - 2:30pm');

insert into entries (user_id, shop_id, drink_order, rating, review, would_recommend) values (1, 1, 'Iced Vanilla Latte', 5, 'Perfectly sweet, just how I like it.', true);
insert into entries (user_id, shop_id, drink_order, rating, review, would_recommend) values (1, 3, 'Cold Brew', 4, 'Good coffee. Needs more sugar.', false);
insert into entries (user_id, shop_id, drink_order, rating, review, would_recommend) values (2, 2, 'Mocha Latte', 5, 'This is the most delicious thing I have ever tasted, and I want more!', true);
insert into entries (user_id, shop_id, drink_order, rating, review, would_recommend) values (3, 2, 'Americano', 3, 'As expected. Nothing special.', false);
insert into entries (user_id, shop_id, drink_order, rating, review, would_recommend) values (3, 3, 'Americano', 4, 'I love it.', true);
insert into entries (user_id, shop_id, drink_order, rating, review, would_recommend) values (3, 3, 'Americano', 5, 'This is my favortie drink ever.', true);
insert into entries (user_id, shop_id, drink_order, rating, review, would_recommend) values (4, 1, 'Cortado', 2, 'The place is too loud and there are too many people, but the coffee is good. I will order to go next time.', false);

commit;
