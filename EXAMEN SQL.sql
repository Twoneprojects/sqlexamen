EXAMEN SQL 
1)
SELECT * FROM staff;

2)
SELECT city_id, city FROM city;

3)
SELECT * FROM customer 
WHERE active LIKE 1;

4)
SELECT * FROM payment 
WHERE payment_date LIKE '2005-07%';

5)
SELECT * FROM rental
ORDER BY rental_date DESC
LIMIT 15;

6)
SELECT * FROM customer
ORDER BY last_name, first_name ASC
LIMIT  20;

7)
INSERT INTO `language`(
    `name`,`last_update`)
    VALUES("west-vlaams",NOW());

8)
INSERT INTO `language`(
    `name`,`last_update`)
    VALUES("west-vlaams2",NOW()),("westvlaams3",NOW());

9)
SELECT city.city as city, CONCAT(customer.first_name ,' ', customer.last_name) as volledige_naam  from customer
JOIN address using (address_id)
JOIN city using (city_id);





11)
SELECT store.store_id, count(rental.rental_id) as aantal_rentals 
FROM rental
LEFT JOIN staff ON (rental.staff_id)
LEFT JOIN store ON (staff.store_id)
WHERE rental.rental_date LIKE '2005%';

12)


13)

CREATE VIEW klanten_per_stad
AS
SELECT city.city_id as city_id ,city.city as city, count(customer.customer_id) as customer_count
FROM city
LEFT JOIN address ON city.city_id = address.city_id
Left JOIN customer ON address.address_id = customer.address_id
GROUP BY city.city_id;

14)
DROP PROCEDURE IF EXISTS
sp_totaal_gehuurd_door_een_klant;
DELIMITER //
CREATE PROCEDURE sp_totaal_gehuurd_door_een_klant(IN voornaam varchar(50), IN achternaam varchar(50), OUT p_aantal INT)
BEGIN 
	SELECT customer.first_name INTO voornaam, customer.last_name INTO achternaam, count(rental.rental_id) INTO p_aantal
    FROM customer
    left join rental on customer.customer_id = rental.customer_id
    group BY customer.customer_id;
    END //
    
    DELIMITER ;


15)
CREATE DATABASE IF NOT EXISTS dev_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE dev_db;

CREATE TABLE project (
  project_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE developer (
  developer_id      INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  first_name       VARCHAR(100) NOT NULL,
  last_name    VARCHAR(100) NOT NULL,
    email    VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE project_developer (
  project_id         INT UNSIGNED NOT NULL PRIMARY KEY,
  developer_id  INT UNSIGNED NOT NULL,
  role varchar(50) not null,
  CONSTRAINT uq_project_developer UNIQUE (project_id, developer_id),
  CONSTRAINT fk_pd_project
    FOREIGN KEY (project_id)
    REFERENCES project(project_id)
    ON UPDATE RESTRICT
    ON DELETE CASCADE,
  CONSTRAINT fk_pd_developer
    FOREIGN KEY (developer_id)
    REFERENCES developer(developer_id)
    ON UPDATE RESTRICT
    ON DELETE CASCADE
) ENGINE=InnoDB;