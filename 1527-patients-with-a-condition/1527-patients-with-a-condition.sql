/*
- Find the patient id, patient name, conditions who have Type I diabetes
- starts with DIAB1 prefix
- No order
*/
/*
SELECT
    *
FROM
    Patients
WHERE 
    conditions LIKE 'DIAB1%' OR conditions LIKE '% DIAB1%'
*/

SELECT 
    *
FROM
    Patients
WHERE
    conditions REGEXP '(^| )DIAB1'