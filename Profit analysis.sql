use project_profit_analysis;
# select count(*) from startup;
select * from startup;

#total profit
select concat(round(sum(profit)/1000000,2),' M') as Total_profit
 from startup;
 
 # average admin spend
select concat(round(avg(Administration)/1000,2),'K') as Avg_Administration_spend from startup;

# average RD_spend
select concat(round(avg(RD_Spend)/1000,2),' K') as Avg_RD_spend from startup;

# average marketing spend
select concat(round(avg(Marketing_Spend)/1000,2),' K') as Avg_Marketing_spend from startup;

#average profit per state
select State, concat(round(avg(profit)/1000,2), ' K') as Avg_profit_per_state from startup group by state desc;

#average profit percentage per state
select State, concat(round(avg((profit/(RD_spend + Administration + Marketing_spend))*100),2),' %') as Avg_profit_percentage_per_state from startup group by state desc;

# total spending 
select concat(round(sum(RD_spend + Administration + Marketing_spend)/1000000,2),' M') as Total_spending from startup;

# total profit by state
select state, concat(round(sum(profit)/1000000,2),' M') as Total_profit_by_state from startup group by state;

# best performing state
select state
from (
	select state, sum(profit) as State_profit
    from startup
    group by state 
    ) t
order by State_profit desc
limit 1;

# total RD_spend by each state
select State, concat(round(sum(RD_Spend)/1000000,2),' M') as RD_spend_per_state from startup group by State;

# total Adminstration_spend by each state
select State, concat(round(sum(Administration)/1000000,2),' M') as Admin_spend_per_state from startup group by State;

# total marketing spend by each state
select State, concat(round(sum(Marketing_spend)/1000000,2),' M') as Marketing_spend_per_state from startup group by State;

# ROI percentage for individual startup 
select 
	State, Profit, Marketing_spend, Administration, RD_Spend,
    (RD_Spend + Administration + Marketing_spend) as Total_spending,
    Concat(Round(((Profit - (RD_Spend + Administration + Marketing_spend)) *100.0 / (RD_spend + Administration + Marketing_Spend)),2), ' %') as ROI_Percentage  
from startup;

# ROI percentage for each state
SELECT 
    State,
    CONCAT(
        ROUND(
            ((SUM(Profit) - SUM(RD_Spend + Administration + Marketing_Spend)) 
              / SUM(RD_Spend + Administration + Marketing_Spend)) * 100
        , 2
        ),
        ' %'
    ) AS ROI_percentage_each_state
FROM startup
GROUP BY State;

# spend per category for each state
select 
	State,
    concat(round(avg(RD_spend)/1000,0),' K') as RD_spend,
	concat(round(avg(Marketing_spend)/1000,0),' K') as Marketing_spend,    
	concat(round(avg(Administration)/1000,0),' K') as Admin_spend
from startup
group by state;

# avg overall ROI
SELECT 
   concat( ROUND(
      (SUM(Profit) - SUM(RD_spend + Administration + Marketing_spend))
      / NULLIF(SUM(RD_spend + Administration + Marketing_spend),0)
      * 100.0
    , 2),' %') AS Overall_ROI_Percentage
FROM startup;


    