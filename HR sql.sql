create database HR;
use hr;
select count(employeeid) from hr2;
desc hr2;

#Average working years for each Department
select department,count(employeeid) Employee_Count from hr2
group by department order by 2 desc;

#Total Count of Employees
select count(employeeid) Employee_Count from hr2;

#Total Count of Male Employees
select count(employeeid) Male_Employee_Count from hr2
where gender="Male";

#Total Count of Female Employees
select count(employeeid) Female_Employee_Count from hr2
where gender="Female";

#Total Count of Resigned Employees (Attrition)
select count(employeeid) Resigned_Employee_Count from hr2
where attrition="Yes";

#Total Count of active Employees
select count(employeeid) Active_Employee_Count from hr2
where attrition="No";

#Average Hourly rate of Male Research Scientist
select Jobrole,gender,avg(hourlyrate) Avg_hrlyrate_MaleResearchScientist from hr2
where jobrole="Research Scientist" and gender="Male";

#Average working years for each Department
Select department,avg(totalworkingyears) Avg_Working_Years,avg(yearsatcompany) Avg_Working_Yearsatthiscompany from hr2
group by department;

#Average attrition rate
select department,avg(attrition_rate) Attrition_Rate from hr2
group by department;

#Departmentwise attriton rate
SELECT
    Department,
    AVG(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Avg_Attrition_Rate
FROM
    hr2
GROUP BY
    Department;

#Job Role Vs Work life balance
select jobrole,worklifebal,count(employeeid) Count_Of_Employees from hr2
group by 1,2 order by 1,2;

#Average Attrition rate for all Departments   
SELECT Department,
ROUND((COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0) / 
(SELECT COUNT(*) FROM hr2 WHERE Attrition = 'Yes'), 2) AS Attrition_Percentage_of_TotalAttrition
FROM
    hr2
WHERE
    Attrition = 'Yes'
GROUP BY
    Department;
    
#Attrition rate Vs Monthly income stats    
SELECT salarystatus,
ROUND((COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0) / 
(SELECT COUNT(*) FROM hr2 WHERE Attrition = 'Yes'), 2) AS Attrition_Salarystatus
FROM
    hr2
WHERE
    Attrition = 'Yes'
GROUP BY 1
order by 2 desc;

#Attrition rate Vs Year since last promotion relation
SELECT lastpromotionyears,
ROUND((COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0) / 
(SELECT COUNT(*) FROM hr2 WHERE Attrition = 'Yes'), 2) AS Attrition_Salarystatus
FROM
    hr2
WHERE
    Attrition = 'Yes'
GROUP BY 1
order by 2 desc;

#Average Salary
select avg(monthlyincome) Average_Salary from hr2;

select department,avg(monthlyincome) Avg_Salary from hr2
group by 1 order by 2 desc;

#Employee count by Age group
select agegroup,count(employeeid) from hr2
group by 1 order by 2 desc;
