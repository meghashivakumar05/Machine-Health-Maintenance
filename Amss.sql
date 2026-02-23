Select MachineID,
       avg(Temperature),
       max(Vibration)
from ams
group by MachineID;

select * from ams
where Temperature >= 85 and Vibration >= 4.5;
   
select MachineID,
    avg(Temperature) as Avg_Temp,
    avg(Vibration) as Avg_Vibration,
    avg(Pressure) as Avg_Pressure
from ams
group by MachineID;

select
    MachineID,
    (avg(Temperature)*0.4 + avg(Vibration)*0.3 + avg(Pressure)*0.3) as RiskScore
from ams
group by MachineID;

select 
    MachineID,
    case
        when RiskScore > 80 then 'High'
        when RiskScore > 60 then 'Medium'
        else 'Low'
    end as  RiskCategory
from (
    select  
        MachineID,
        (avg(Temperature)*0.4 + avg(Vibration)*0.3 + avg(Pressure)*0.3) as RiskScore
    from ams
    GROUP BY MachineID
) t;

select 
    MachineID,
    avg(Temperature) as Avg_Temp,
    avg(Vibration) as Avg_Vibration
from ams
group by MachineID
order by Avg_Temp desc
limit 10;

select 
    Maintenance_Type,
    COUNT(*) as Count
from ams
group by Maintenance_Type;

select 
    avg(Downtime) as Avg_Downtime
from ams;

select
    case 
        when Temperature > 85 then 'High Temp'
        else 'Normal'
    end as Temp_Category,
    avg(DefectCount) as Avg_Defects
from ams
group by Temp_Category;

select 
    case 
        when Vibration > 50 then 'High Vibration'
        else 'Normal'
    end as Vib_Category,
    avg(DefectCount) as Avg_Defects
from ams
group by Vib_Category;

 select MachineID,
       sum(DefectCount) / sum(ProductionUnits) as Defect_Rate
from amss
group by MachineID;

select MachineID,
       SUM(Downtime) as Total_Downtime
from amss
group by MachineID;

select MachineID,
       sum(DefectCount) as Total_Defects,
       sum(Downtime) as Total_Downtime
from amss
group by MachineID
order by Total_Defects desc;




























