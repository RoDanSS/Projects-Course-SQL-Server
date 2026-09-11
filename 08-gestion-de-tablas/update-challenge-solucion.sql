USE SAMPLEDB
GO

SELECT *
FROM dbo.emp;

UPDATE dbo.emp
SET last_name = 'Greenbank'
WHERE emp_id = 2;

SELECT *
FROM dbo.emp;