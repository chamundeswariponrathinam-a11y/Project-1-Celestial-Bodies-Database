create database universe;
use universe;
create table galaxy (
    galaxy_id int primary key auto_increment,
    Name varchar(100) unique not null,
    galaxy_type text,
    distance_from_earth int,
    is_visible boolean
);

create table star (
    star_id int primary key auto_increment,
    Name varchar(100) unique not null,
    galaxy_id int not null,
    temperature int,
    is_active boolean,
    foreign key (galaxy_id) references galaxy(galaxy_id)
);

create table planet (
    planet_id int primary key auto_increment,
    Name varchar(100) unique not null,
    star_id int not null,
    radius int,
    has_life boolean,
    foreign key (star_id) references star(star_id)
);

create table moon (
    moon_id int primary key auto_increment,
    Name varchar(100) unique not null,
    planet_id int not null,
    radius int,
	foreign key(planet_id) references planet(planet_id)
);


insert into galaxy (name, galaxy_type, distance_from_earth, is_visible)
values
('Milky Way', 'Spiral', 0, true),
('Andromeda', 'Spiral', 2537000, true);

insert into star (name, galaxy_id, temperature, is_active)
values
('Sun', 1, 5778, TRUE),
('Sirius', 1, 9940, true),
('Proxima Centauri', 1, 3042, true);

insert into planet (name, star_id, radius, has_life)
values
('Mercury', 1, 2439.7, false),
('Venus', 1, 6051.8, false),
('Earth', 1, 6371, true),
('Mars', 1, 3389.5, false),
('Jupiter', 1, 69911, false),
('Saturn', 1, 58232, false),
('Uranus', 1, 25362, false),
('Neptune', 1, 24622, false),
('Pluto', 1, 1188.3, false),
('Planet X', 2, 10000, false),
('Planet Y', 2, 12000, false),
('Planet Z', 3, 9000, false);

insert into moon (name, planet_id, radius)values
('Moon', 3, 1737.4),
('Phobos', 4, 11.3),
('Deimos', 4, 6.2),
('Io', 5, 1821.6),
('Europa', 5, 1560.8),
('Ganymede', 5, 2634.1),
('Callisto', 5, 2410.3),
('Titan', 6, 2574.7),
('Enceladus', 6, 252.1),
('Mimas', 6, 198.2),
('Triton', 8, 1353.4),
('Proteus', 8, 210),
('Oberon', 7, 761.4),
('Titania', 7, 788.9),
('Ariel', 7, 578.9),
('Umbriel', 7, 584.7),
('Charon', 9, 606),
('Nix', 9, 19.5),
('Hydra', 9, 25),
('Kerberos', 9, 6);

-- Q1. Display all planets.
select * from planet;

-- Q2. Display planets and their star names.
select p.name as planet_name, s.name as star_name
from planet p join star s on p.star_id = s.star_id;

-- Q3. Find the number of planets.
select count(*) as Total_planets from planet;

-- Q4. Find the number of moons for each planet.
select p.name, count(m.moon_id) as total_moons from planet p
left join moon m on p.planet_id = m.planet_id group by p.name;

-- Q5. Display planets that have moons.
select distinct p.name from planet p inner join moon m
on p.planet_id = m.planet_id;
