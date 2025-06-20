-- 1. Get the first 10 rows and all columns of the animals table (get all columns but limit the result of the query to 10 items).

    SELECT *
    FROM animals
    LIMIT 10


-- 2. Get a list of the unique breeds of animals.

    SELECT 
        DISTINCT breed AS animal_breed
    FROM animals
     


-- 3. Get all of the ages and weights of black dogs (`type` is `dog` and `color` is `black`).

    SELECT
        age AS blackdog_age,
        breed AS blackdog_breed,
        type,
        color
    FROM `animals`
    GROUP BY type    
    WHERE type = 'dog' AND color ='red';
    
   


-- 4. Get all of the types and breeds of animals that weigh more than 55 pounds.

SELECT
        weight AS weight_animal,
        breed AS breed_animal,
        type AS type_animal,
        id AS ANIMAL_NAME
FROM `animals`
GROUP BY id   
WHERE weight >55;
    


-- 5. Get a list of all customers using gmail (customers whose emails end in `@gmail.com`).
SELECT
    email AS customer_email
FROM customers





-- 6. Get the average weight by breed of breeds that average at least 40 pounds.

SELECT
 breed,
 AVG(breed)AS avg_breed
FROM `animals`
WHERE WEIGHT> 40



-- 7. Get the last name of all people who have adopted a cat (`type` is `cat`).

SELECT 
 c.last_name AS customer_lastname,
 c.Pet_id,
 a.id,
 a.type
FROM `animals`AS a
INNER JOIN 'customers'AS c
ON Pet_id = a.id
WHERE a.id = cat;


-- 8. Grouping by type, get the average age of each type of animal. Name the average age column `avg_age`.
SELECT
   AVG(age) AS Avg_type,
    type
FROM `animal`
GROUP BY type;


-- 9. How many rabbits (`type` is `rabbit`) are located in New York (`state` is New York)?
SELECT
    a.type,
    c.location
    COUNT(type)
FROM 'animals' AS a
INNER JOIN 'location' AS c
ON a.id =c.id
WHERE type = 'rabbit' AND LOCATION ='New York';



-- 10. Get the pet ID, breed, customer ID, and city of dogs (`type` is `dog`) who have been adopted (`adopted` is `Yes` or `yes`). Order the results alphabetically by breed.

SELECT
 a.pet ID,
 a.breed,
 c.customer ID,
 a.adopted
a.breed
    FROM 'animals' AS a
INNER JOIN 'location' AS c
ON a.id =c.id
WHERE `adopted`= `Yes` OR adopted`= `yes`
ORDER BY Breed DESC;
 


