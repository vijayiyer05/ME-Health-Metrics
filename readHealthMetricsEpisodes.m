function T = readHealthMetricsEpisodes(trailingXMonths)
% Read the incapacity episodes data 

dsNow = datetime("now");
currentYear = year(dsNow);
earliestYear = year(dsNow - calyears(floor(trailingXMonths/12)));

setenv('AWS_DEFAULT_REGION','us-east-2');
readYearFcn = @(yearVal) readtable('s3://vijayiyer05-me-health-metrics/HealthTracking.xlsx','Sheet',string(yearVal)+"Episodes",'TextType','string');

yearRange = earliestYear:currentYear;
for yy = 1:numel(yearRange)
    if yy == 1
        T = readYearFcn(yearRange(yy));
    else
        T = [T; readYearFcn(yearRange(yy))]; %#ok<AGROW>
    end
end
T = sortrows(T,"Timestamp","ascend");