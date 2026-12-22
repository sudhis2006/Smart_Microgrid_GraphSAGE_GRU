function Pload = import_day_ahead_forecast(csvPath)
%IMPORT_DAY_AHEAD_FORECAST Convert notebook export into W timeseries.
% Example:
%   Pload = import_day_ahead_forecast("simulink_day_ahead.csv");
%   % Use Pload.total_kw in a From Workspace block (despite suffix, values are W).
% Time scale: seconds. Output timeseries DataInfo.Units is W.
T = readtable(csvPath, 'VariableNamingRule', 'preserve');
names = string(T.Properties.VariableNames);
assert(ismember("time_s", names), 'Missing time_s column.');
assert(height(T) == 24 && isequal(double(T.time_s), (0:23)'*3600), ...
    'Expected 24 hourly rows beginning at 0 seconds.');
powerNames = names(endsWith(names, "_kw"));
assert(ismember("total_kw", powerNames), 'Missing total_kw column.');
t = [double(T.time_s); 86400];
Pload = struct();
for k = 1:numel(powerNames)
    field = char(powerNames(k));
    p = double(T.(field));
    assert(all(isfinite(p) & p >= 0), 'Invalid native demand in %s.', field);
    ts = timeseries([p; p(end)] * 1000, t);
    ts.Name = field;
    ts.DataInfo.Units = 'W';
    ts = setinterpmethod(ts, 'zoh');
    Pload.(field) = ts;
end
end
