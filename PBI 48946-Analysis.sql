select * from fmis.lookup_GISRoutes where stateid=4 and YearId=2024 and RouteId like '%I%10%'
select * from fmis.lookup_GISRoutes where stateid=4 and YearId=2023 and RouteId like '%I%10%'

~~I~010~~~~~~~~~~~~~~~~~~~~~~~~~

**I*010*************************

select * from fmis.Lookup_GisSections where stateid=4 and YearId=2024 and RouteId='~~I~010~~~~~~~~~~~~~~~~~~~~~~~~~'
select * from fmis.Pending_ProjectDetailGisLocationFunds where recipientid=4 and FederalProjectNumber='010E235'

select * from fmis.monthly_projectdetails where recipientid=46 and Federalprojectnumber='000S421' and programcodeid='YS30' and MonthEnd='9/1/2025'
select * from fmis.fundsources where fundsourceid='YS30'

select * from fmis.lookup_recipients;

select * from fmis.monthly_FundBalances where recipientid=46 and ProgramCodeId='GRC0' and monthend='9/1/2025' --5090165.81
select * from fmis.monthly_FundBalances where recipientid=46 and ProgramCodeId='GRC0' and monthend='9/1/2024' --5090165.81
select sum(federalfunds) from fmis.monthly_projectdetails where RecipientId=46 and IsSafety=1 and MonthEnd='9/1/2025'
select sum(FYFederalFunds) from fmis.monthly_projectdetails where RecipientId=46 and IsSafety=1 and MonthEnd='9/1/2025'
--select * from fmis.monthly_FundBalances where recipientid=46 and ProgramCodeId='GRC0' and monthend='9/1/2025' --5090165.81
select sum(federalfunds) from fmis.monthly_projectdetails where RecipientId=46 and IsSafety=1 and MonthEnd='9/1/2024'
select 146162497.54-141072331.73
select 147151069.00-146162497.54

select 5090165.81-5175521.30

with FY2025SafetyObligations as
(
 select RecipientId, FederalProjectNumber, ProgramCodeId, LineNumber, FederalFunds 
 from fmis.monthly_projectdetails where RecipientId=46 and IsSafety=1 and MonthEnd='9/1/2025'
 ),
 FY2024SafetyObligations as
 (
 select RecipientId, FederalProjectNumber, ProgramCodeId, LineNumber, FederalFunds 
 from fmis.monthly_projectdetails where RecipientId=46 and IsSafety=1 and MonthEnd='9/1/2024'
 ),
 calculatedSafetyFYObligations as
 (
    select isnull(f1.RecipientId,f2.RecipientId) RecipientId, isnull(f1.FederalProjectNumber,f2.FederalProjectNumber) FederalProjectNumber,
	isnull(f1.ProgramCodeId,f2.programcodeid) Programcodeid,isnull(f1.LineNumber,f2.LineNumber) LineNumber,
	isnull(f1.FederalFunds,0)-isnull(f2.Federalfunds,0) FY2025SafetyObligations 
	from FY2025SafetyObligations f1
	--left join FY2024SafetyObligations f2 on f1.RecipientId = f2.RecipientId and f1.FederalProjectNumber = f2.FederalProjectNumber
	full join FY2024SafetyObligations f2 on f1.RecipientId = f2.RecipientId and f1.FederalProjectNumber = f2.FederalProjectNumber
	 and f1.ProgramCodeId = f2.ProgramCodeId and f1.LineNumber = f2.LineNumber
 )
 --select * from calculatedSafetyFYObligations
 ,
 actualSafetyFYObligationsInTable as 
 (
 select RecipientId, FederalProjectNumber, ProgramCodeId, LineNumber, FYFederalFunds 
 from fmis.monthly_projectdetails where RecipientId=46 and IsSafety=1 and MonthEnd='9/1/2025'
 )
 --select * from actualSafetyFYObligationsInTable
 --select sum(f1.FY2025SafetyObligations) from calculatedSafetyFYObligations f1
 select f1.*,f2.* from calculatedSafetyFYObligations f1
 full join actualSafetyFYObligationsInTable f2 on f1.RecipientId = f2.RecipientId and f1.FederalProjectNumber = f2.FederalProjectNumber
	 and f1.ProgramCodeId = f2.ProgramCodeId and f1.LineNumber = f2.LineNumber
 where isnull(f1.FY2025SafetyObligations,0) <> isnull(f2.FYFederalFunds,0)

 select IsSafety from fmis.monthly_projectdetails where RecipientId=46 and FederalProjectNumber='000S421' and ProgramCodeId='YS30' and LineNumber=2 and MonthEnd='9/1/2025'
 select IsSafety from fmis.monthly_projectdetails where RecipientId=46 and FederalProjectNumber='0040239' and ProgramCodeId='ZS3E' and LineNumber=4 and MonthEnd='9/1/2025'

 select IsSafety from fmis.monthly_projectdetails where RecipientId=46 and FederalProjectNumber='000S421' and ProgramCodeId='YS30' and LineNumber=2 and MonthEnd='9/1/2024'
 select IsSafety from fmis.monthly_projectdetails where RecipientId=46 and FederalProjectNumber='0040239' and ProgramCodeId='ZS3E' and LineNumber=4 and MonthEnd='9/1/2024'