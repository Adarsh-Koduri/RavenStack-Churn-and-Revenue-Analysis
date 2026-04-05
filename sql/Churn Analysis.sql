-- Overview of the Dataset;
select * from final_account_analytics faa ;

-- How much % of customers are leaving? ;
select count(*) as total_accounts,
		sum(churn_flag) as churned_accounts,
		round(sum(churn_flag)*100/count(*),2) as churn_pct
from final_account_analytics faa ;

-- How much revenue is at risk due to churn? ;
select sum(total_mrr) as total_mrr,
		sum(case when churn_flag = 1 then total_mrr  else 0 end) as churned_mrr,
		round(sum(case when churn_flag =1 then total_mrr else 0 end)*100/sum(total_mrr),2) as churned_mrr_pct
from final_account_analytics faa ;

-- Which Plan tier has more churn rate? ;
select
		plan_tier,
		count(*) as total_accounts,
		sum(churn_flag) as churned,
		round(sum(churn_flag)*100/count(*),2) as churn_rate_pct
	from final_account_analytics faa 
	group by plan_tier 
	order by churn_rate_pct desc;

-- Which industry has more churn rate? ;
select 
	industry,
	count(*) as total_accounts,
	sum(churn_flag) as churned,
	round(sum(churn_flag)*100/count(*),2) as churn_rate_pct
from final_account_analytics faa 
group by faa.industry
order by churn_rate_pct desc ;

-- Churn rate in trial vs Non-trial ;
select
	faa.is_trial,
	count(*) as total_accounts,
	sum(churn_flag) as churned,
	round(sum(churn_flag)*100/count(*),2) as churn_rate_pct
from final_account_analytics faa 
group by faa.is_trial ;

-- Do users churn because they don't use the product much?
select 
		churn_flag,
		round(avg(total_usage_count)) as avg_usage,
		round(avg(distinct_features_used)) as avg_features,
		round(avg(total_usage_duration)) as avg_usage_duration
from final_account_analytics faa
group by churn_flag;

-- Do errors lead to churn?
select
		churn_flag,
		round(avg(total_errors),2) as avg_errors
	from final_account_analytics faa 
	group by churn_flag ;
		
-- What's the impact of support on churn?
select
		churn_flag,
		round(avg(total_tickets),2) as avg_tickets,
		round(avg(avg_response_time),2) as avg_response,
		round(avg(avg_resolution_time),2) as avg_resolution,
		round(avg(total_escalations),2) as avg_escalation
	from final_account_analytics faa 
	group by churn_flag ;

SELECT 
    churn_flag,
    ROUND(AVG(avg_satisfaction),2) AS avg_satisfaction
FROM final_account_analytics
GROUP BY churn_flag;

SELECT 
    churn_flag,
    ROUND(AVG(total_upgrades),2) AS avg_upgrades,
    ROUND(AVG(total_downgrades),2) AS avg_downgrades
FROM final_account_analytics
GROUP BY churn_flag;

SELECT 
    churn_flag,
    ROUND(AVG(auto_renew_count),2) AS avg_auto_renew
FROM final_account_analytics
GROUP BY churn_flag;

SELECT 
    churn_flag,
    ROUND(AVG(total_mrr),2) AS avg_mrr,
    ROUND(AVG(total_arr),2) AS avg_arr
FROM final_account_analytics
GROUP BY churn_flag;














































