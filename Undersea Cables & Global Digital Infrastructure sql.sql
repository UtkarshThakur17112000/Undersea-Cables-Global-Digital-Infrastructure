/*
1. How has total submarine cable capacity evolved from 2015 to 2026?
Purpose: Evaluate the growth of global submarine cable infrastructure and identify periods of accelerated capacity expansion.

2. Which years experienced the largest year-over-year increase in total design capacity?
Purpose: Identify periods of significant infrastructure investment and understand when global network expansion accelerated.

3. Which ocean routes contain the highest total submarine cable capacity?
Purpose: Identify strategically important connectivity corridors where large amounts of global network capacity are concentrated.

4. Which ocean routes have the highest average cable utilization?
Purpose: Identify routes experiencing the greatest capacity pressure and determine where additional infrastructure may eventually be required.

5. Which submarine cable systems have the largest amount of unused capacity?
Purpose: Identify underutilized infrastructure with significant available capacity that could absorb additional traffic without immediate new construction.

6. Which submarine cable systems operate at the highest utilization levels?
Purpose: Identify highly utilized infrastructure that may require capacity expansion, upgrades, or additional route diversification.

7. Which operator types maintain the highest average network utilization?
Purpose: Compare infrastructure utilization across carriers, consortiums, hyperscalers, and government operators to identify the most efficient ownership models.

8. Which submarine cable systems provide the highest network capacity per kilometer deployed?
Purpose: Measure infrastructure efficiency and identify cable systems delivering the greatest transmission capacity relative to physical deployment length.

9. Which relatively young submarine cable systems have the highest vulnerability scores?
Purpose: Identify hidden infrastructure risks that cannot be explained by cable age alone.

10. Which submarine cable systems have experienced the highest number of historical fault events?
Purpose: Identify repeatedly failing infrastructure that may require enhanced monitoring, preventive maintenance, or replacement.

11. Which fault causes account for the largest share of submarine cable failures?
Purpose: Determine the primary sources of infrastructure disruption and identify where preventive risk-management efforts should be focused.

12. How does cable age relate to historical fault frequency?
Purpose: Evaluate whether older submarine cable systems experience higher failure rates and determine whether aging infrastructure represents a significant operational risk.

13. Does higher cable utilization correspond to higher fault frequency?
Purpose: Determine whether heavily utilized infrastructure experiences greater operational risk than cables operating with substantial capacity headroom.

14. Which maritime chokepoints contain the greatest concentration of submarine cable capacity?
Purpose: Identify geographic bottlenecks where disruption to a relatively small number of strategic locations could affect significant amounts of global connectivity.

15. Which submarine cable systems connect the largest number of countries?
Purpose: Measure the geographic reach of cable systems and identify highly connected infrastructure that could play a critical role in international network resilience.

16. Which ocean regions combine high utilization, low route redundancy, and elevated vulnerability?
Purpose: Identify regions where simultaneous capacity constraints and resilience weaknesses could create the greatest systemic infrastructure risk.

17. Which operator types maintain the lowest average vulnerability while managing extensive cable networks?
Purpose: Benchmark operational resilience across ownership models and identify operator types associated with comparatively lower infrastructure exposure.

18. How has hyperscaler-owned submarine cable capacity changed over time?
Purpose: Evaluate whether hyperscalers are becoming increasingly important participants in global submarine cable infrastructure and capacity deployment.

19. Which combinations of utilization, vulnerability, redundancy, and age are associated with the highest probability of a cable fault next year?
Purpose: Identify combinations of infrastructure conditions associated with elevated forward-looking failure risk and develop a proactive risk-ranking framework.

20. Which submarine cable systems should be prioritized for replacement or modernization?
Purpose: Develop an investment prioritization framework using cable age, utilization, vulnerability, route redundancy, and historical fault frequency to identify infrastructure requiring the greatest attention.
*/


SELECT * FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`;


# 1. How has total submarine cable capacity evolved from 2015 to 2026?
# Purpose: Evaluate the growth of global submarine cable infrastructure and identify periods of accelerated capacity expansion.

SELECT year, round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps,
round((SUM(design_capacity_tbps) -LAG(SUM(design_capacity_tbps) ) Over(Order by year))*100.0/LAG(SUM(design_capacity_tbps)) Over(Order by year) ,2) as pct_design_capacity_tbps
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by year;



# 2. Which years experienced the largest year-over-year increase in total design capacity?
# Purpose: Identify periods of significant infrastructure investment and understand when global network expansion accelerated.
with cte as (SELECT year, round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps,
round((SUM(design_capacity_tbps) -LAG(SUM(design_capacity_tbps) ) Over(Order by year))*100.0/LAG(SUM(design_capacity_tbps)) Over(Order by year) ,2) as pct_design_capacity_tbps
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by year)
select * from cte
order by pct_design_capacity_tbps desc
limit 5;

# 3. Which ocean routes contain the highest total submarine cable capacity?
# Purpose: Identify strategically important connectivity corridors where large amounts of global network capacity are concentrated.
SELECT 
	ocean_route, 
	round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by ocean_route
Order by total_design_capacity_tbps desc;

# 4. Which ocean routes have the highest average cable utilization?
# Purpose: Identify routes experiencing the greatest capacity pressure and determine where additional infrastructure may eventually be required.
SELECT 
	ocean_route, 
	round(AVG(utilization_pct),2) as avg_utilization_pct
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by ocean_route
Order by avg_utilization_pct desc;

# 5. Which submarine cable systems have the largest amount of unused capacity?
# Purpose: Identify underutilized infrastructure with significant available capacity that could absorb additional traffic without immediate new construction.
SELECT 
	cable_id, 
	round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps,
    round(SUM(lit_capacity_tbps),2) as total_lit_capacity_tbps,
    round(sum(design_capacity_tbps-lit_capacity_tbps),2) as unused_capacity_tbps
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by cable_id
Order by unused_capacity_tbps desc
Limit 10;

# 6. Which submarine cable systems operate at the highest utilization levels?
# Purpose: Identify highly utilized infrastructure that may require capacity expansion, upgrades, or additional route diversification.
SELECT 
	cable_id, 
	round(AVG(utilization_pct),2) as avg_utilization_pct
  FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by cable_id
Order by avg_utilization_pct desc
Limit 10;

# 7. Which operator types maintain the highest average network utilization?
# Purpose: Compare infrastructure utilization across carriers, consortiums, hyperscalers, and government operators to identify the most efficient ownership models.
SELECT 
	operator_type, 
	round(AVG(utilization_pct),2) as avg_utilization_pct
  FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by operator_type
Order by avg_utilization_pct desc;

# 8. Which submarine cable systems provide the highest network capacity per kilometer deployed?
# Purpose: Measure infrastructure efficiency and identify cable systems delivering the greatest transmission capacity relative to physical deployment length.
SELECT 
	cable_id, 
	round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps,
    round(SUM(length_km),2) as total_length_km,
    round(SUM(design_capacity_tbps) / SUM(length_km),2) as design_capacity_per_kilometer
  FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by cable_id
Order by design_capacity_per_kilometer desc
Limit 10;

# 9. Which relatively young submarine cable systems have the highest vulnerability scores?
# Purpose: Identify hidden infrastructure risks that cannot be explained by cable age alone.
SELECT 
	cable_id, 
    round(avg(age_years),2) as avg_age_years,
    round(avg(vulnerability_index) ,2) as avg_vulnerability_index
  FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
where age_years<=10
group by cable_id
Order by avg_vulnerability_index desc
Limit 10;

# 10. Which submarine cable systems have experienced the highest number of historical fault events?
# Purpose: Identify repeatedly failing infrastructure that may require enhanced monitoring, preventive maintenance, or replacement.
SELECT 
	cable_id, 
    Round(sum(fault_this_year),2) as total_historical_faults,
    round(avg(age_years),2) as avg_age_years,
    round(avg(vulnerability_index) ,2) as avg_vulnerability_index
  FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by cable_id
Order by total_historical_faults desc
Limit 10;


# 11. Which fault causes account for the largest share of submarine cable failures?
# Purpose: Determine the primary sources of infrastructure disruption and identify where preventive risk-management efforts should be focused.
SELECT 
	fault_cause, 
    Round(sum(fault_this_year),2) as total_historical_faults,
    round(avg(age_years),2) as avg_age_years,
    round(avg(vulnerability_index) ,2) as avg_vulnerability_index
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
where fault_cause<>'none'
group by fault_cause
Order by total_historical_faults desc;



# 12. How does cable age relate to historical fault frequency?
# Purpose: Evaluate whether older submarine cable systems experience higher failure rates and determine whether aging infrastructure represents a significant operational risk.
SELECT 
	age_years, 
    COUNT(*) AS total_cable_observations,
    Round(sum(fault_this_year),2) as total_historical_faults,
    round(avg(vulnerability_index) ,2) as avg_vulnerability_index,
    ROUND(SUM(fault_this_year) * 100.0 / COUNT(*), 2) AS fault_rate_pct
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by age_years
Order by age_years;


# 13. Does higher cable utilization correspond to higher fault frequency?
# Purpose: Determine whether heavily utilized infrastructure experiences greater operational risk than cables operating with substantial capacity headroom.
SELECT
    CASE
        WHEN utilization_pct < 50 THEN 'Low (<50%)'
        WHEN utilization_pct < 60 THEN 'Moderate (50-60%)'
        WHEN utilization_pct < 70 THEN 'High (60-70%)'
        ELSE 'Very High (>70%)'
    END AS utilization_band,
    COUNT(*) AS total_cable_observations,
    SUM(fault_this_year) AS total_faults,
    ROUND(SUM(fault_this_year) * 100.0 / COUNT(*), 2) AS fault_rate_pct,
    ROUND(AVG(vulnerability_index), 2) AS avg_vulnerability_index
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
GROUP BY utilization_band
ORDER BY fault_rate_pct DESC;


# 14. Which maritime chokepoints contain the greatest concentration of submarine cable capacity?
# Purpose: Identify geographic bottlenecks where disruption to a relatively small number of strategic locations could affect significant amounts of global connectivity.
SELECT 
	chokepoint, 
	round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps,
    round(SUM(length_km),2) as total_length_km,
    round(SUM(design_capacity_tbps) / SUM(length_km),2) as design_capacity_per_kilometer
  FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
Where chokepoint<>'None'
group by chokepoint
Order by total_design_capacity_tbps desc;

# 15. Which submarine cable systems connect the largest number of countries?
# Purpose: Measure the geographic reach of cable systems and identify highly connected infrastructure that could play a critical role in international network resilience.
SELECT 
	chokepoint, 
	round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps,
    round(SUM(length_km),2) as total_length_km,
    round(SUM(design_capacity_tbps) / SUM(length_km),2) as design_capacity_per_kilometer
  FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
Where chokepoint<>'None'
group by chokepoint
Order by total_design_capacity_tbps desc;



# 16. Which ocean regions combine high utilization, low route redundancy, and elevated vulnerability?
# Purpose: Identify regions where simultaneous capacity constraints and resilience weaknesses could create the greatest systemic infrastructure risk.
SELECT 
	ocean_route, 
    Round(avg(utilization_pct),2) as avg_utilization_pct,
    round(avg(route_redundancy),2) as avg_route_redundancy,
    round(avg(vulnerability_index) ,2) as avg_vulnerability_index
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by ocean_route
Having  
Avg(route_redundancy)<=( Select avg(route_redundancy) 
from `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`)
and Avg(utilization_pct)>= ( Select avg(utilization_pct) 
from `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`)
and Avg(vulnerability_index)>= ( Select avg(vulnerability_index) 
from `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`)
;


# 17. Which operator types maintain the lowest average vulnerability while managing extensive cable networks?
# Purpose: Benchmark operational resilience across ownership models and identify operator types associated with comparatively lower infrastructure exposure.
SELECT 
	operator_type, 
    round(avg(design_capacity_tbps),2) as avg_design_capacity_tbps,
    round(avg(vulnerability_index) ,2) as avg_vulnerability_index,
    round(sum(length_km),2) as total_length_km
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
group by operator_type
Having  
Avg(design_capacity_tbps)>= ( Select avg(design_capacity_tbps) 
from `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`)
and Avg(vulnerability_index)<= ( Select avg(vulnerability_index) 
from `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`)
order by avg_vulnerability_index asc;



# 18. How has hyperscaler-owned submarine cable capacity changed over time?
# Purpose: Evaluate whether hyperscalers are becoming increasingly important participants in global submarine cable infrastructure and capacity deployment.
SELECT year, round(SUM(design_capacity_tbps),2) as total_design_capacity_tbps,
round((SUM(design_capacity_tbps) -LAG(SUM(design_capacity_tbps) ) Over(Order by year))*100.0/LAG(SUM(design_capacity_tbps)) Over(Order by year) ,2) as yoy_capacity_growth_pct
FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
where operator_type="hyperscaler"
group by year
order by year;


# 19. Which combinations of utilization, vulnerability, redundancy, and age are associated with the highest probability of a cable fault next year?
# Purpose: Identify combinations of infrastructure conditions associated with elevated forward-looking failure risk and develop a proactive risk-ranking framework.
SELECT
    CASE
        WHEN utilization_pct >= 70 THEN 'High Utilization'
        ELSE 'Lower Utilization'
    END AS utilization_band,

    CASE
        WHEN vulnerability_index >= 50 THEN 'High Vulnerability'
        ELSE 'Lower Vulnerability'
    END AS vulnerability_band,

    CASE
        WHEN route_redundancy <= 40 THEN 'Low Redundancy'
        ELSE 'Higher Redundancy'
    END AS redundancy_band,

    CASE
        WHEN age_years >= 15 THEN 'Older Cable'
        ELSE 'Younger Cable'
    END AS age_band,

    COUNT(*) AS total_observations,

    SUM(fault_next_year) AS next_year_faults,

    ROUND(
        AVG(fault_next_year) * 100,
        2
    ) AS next_year_fault_probability_pct

FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`

WHERE fault_next_year IS NOT NULL

GROUP BY
    utilization_band,
    vulnerability_band,
    redundancy_band,
    age_band

ORDER BY next_year_fault_probability_pct DESC;

# 20. Which submarine cable systems should be prioritized for replacement or modernization?
# Purpose: Develop an investment prioritization framework using cable age, utilization, vulnerability, route redundancy, and historical fault frequency to identify infrastructure requiring the greatest attention.
WITH cable_metrics AS (
    SELECT
        cable_id,
        AVG(age_years) AS avg_age,
        AVG(utilization_pct) AS avg_utilization,
        AVG(vulnerability_index) AS avg_vulnerability,
        AVG(route_redundancy) AS avg_redundancy,
        SUM(fault_this_year) AS historical_faults
    FROM `undersea cables & global digital infrastructure`.`undersea cables & global digital infrastructure`
    GROUP BY cable_id
),

ranked AS (
    SELECT
        *,
        
        RANK() OVER (ORDER BY avg_age DESC) AS age_rank,
        
        RANK() OVER (ORDER BY avg_utilization DESC) AS utilization_rank,
        
        RANK() OVER (ORDER BY avg_vulnerability DESC) AS vulnerability_rank,
        
        RANK() OVER (ORDER BY avg_redundancy ASC) AS redundancy_rank,
        
        RANK() OVER (ORDER BY historical_faults DESC) AS fault_rank

    FROM cable_metrics
)

SELECT
    cable_id,
    ROUND(avg_age,2) AS avg_age_years,
    ROUND(avg_utilization,2) AS avg_utilization_pct,
    ROUND(avg_vulnerability,2) AS avg_vulnerability_index,
    ROUND(avg_redundancy,2) AS avg_route_redundancy,
    historical_faults,

    age_rank,
    utilization_rank,
    vulnerability_rank,
    redundancy_rank,
    fault_rank,
    
    age_rank
    + utilization_rank
    + vulnerability_rank
    + redundancy_rank
    + fault_rank AS priority_score
FROM ranked
ORDER BY priority_score ASC;



