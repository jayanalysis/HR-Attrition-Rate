create database HR_Employee;
create table HR_Attrition_Rate(
ï_»_¿_Age	bigint,
Business_Travel varchar	(300),
Daily_Rate bigint,
Department	varchar	(300),
Distance_From_Home bigint,	
Education	bigint,
Education_Field	varchar	(300),
Employee_Count bigint,	
Employee_Number bigint,	
Environment_Satisfaction bigint,	
Gender	varchar	(300),
Hourly_Rate	bigint,	
Job_Level	bigint,	
Job_Satisfaction bigint,	
Marital_Status	varchar	(300),
Monthly_Income	bigint,	
Num_Companies_Worked	bigint,
Over_18	varchar	(300),
Over_Time	varchar	(300),
Percent_Salary_Hike	bigint,	
Relationship_Satisfaction	bigint,
Standard_Hours	bigint,
Stock_Option_Level	bigint,
Total_Working_Years	bigint,
Training_Times_Last_Year	bigint,
Work_Life_Balance	bigint,
Years_At_Company	bigint,
Years_In_Current_Role	bigint,
Years_Since_Last_Promotion	bigint,
Years_With_Curr_Manager bigint
);
drop table hr_attrition_rate;
select * from hr_attrition_rate;



-- Attrition Rate for Each Department
select Department, count(attrition) as attrition_rate
from hr_attrition_rate
group by Department
order by attrition_rate;

-- Average Years of Service Per Department
select Department, round(avg(Years_At_Company)) as Avg_Years_of_Service
from hr_attrition_rate
group by Department
order by Avg_Years_of_Service;

-- Job Roles With Highest Attrition
select Job_Role, count(Attrition) as Highest_Attrition
from hr_attrition_rate
group by Job_Role
order by Highest_Attrition Desc;

-- Does Salary Influence Attrition
select Attrition, round(avg(Monthly_Income)) as Avg_Monthly_Salary, min(Monthly_Income) as Min_Salary, max(Monthly_Income) as Max_Salary
from hr_attrition_rate
group by Attrition;

-- Is There a Relationship Between Age and Attrition
SELECT 
    CASE 
        WHEN ï»¿Ã¯_Â»_Â¿_Age BETWEEN 18 AND 25 THEN 'Young Adult (18-25)'
        WHEN ï»¿Ã¯_Â»_Â¿_Age BETWEEN 26 AND 35 THEN 'Early Career Professionals (26-35)'
        WHEN ï»¿Ã¯_Â»_Â¿_Age BETWEEN 36 AND 45 THEN 'Mid Career Professionals (36-45)'
        WHEN ï»¿Ã¯_Â»_Â¿_Age BETWEEN 46 AND 55 THEN 'Late Career Professionals (46-55)'
        WHEN ï»¿Ã¯_Â»_Â¿_Age BETWEEN 56 AND 60 THEN 'Near Retirement (56-60)'
        ELSE 'Other'
    END AS Age_Group,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM hr_attrition_rate
GROUP BY Age_Group
ORDER BY Attrition_Count DESC;