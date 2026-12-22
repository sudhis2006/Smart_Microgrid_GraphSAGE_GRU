# MATLAB / Simulink integration

## Existing design model

`matlab/smart_grid.slx` is a saved R2026b Simulink/Simscape model. It includes a three-phase voltage source, PCC and busbar with residential and school/college subsystems. The complete proposed seven-consumer network has not been validated in this repository. MATLAB, Simulink and the applicable electrical modeling toolbox are required.

## Forecast export

Run the notebook to export `microgrid_outputs/simulink_day_ahead.csv`. The file contains 24 hourly rows and columns `time_s`, six consumer demand columns (kW), and `total_kw`. It contains the validation-selected forecast, not necessarily GraphSAGE if another model wins on validation.

In MATLAB, run from the root of the repository:

```matlab
addpath('matlab');
Pload = import_day_ahead_forecast('microgrid_outputs/simulink_day_ahead.csv');
```

Assign the appropriate timeseries to a From Workspace block and connect it to a load interface that accepts time-varying **active power in watts**. Set the stop time to 86400 seconds and disable linear interpolation. For separate consumers, use the matching struct field (for example, `Pload.school_kw`). Confirm the receiving model's expected units, sign convention, voltage dependence, reactive power and per-phase allocation. This import helper is not a completed controller or validated connection.

## DER scenario

The notebook calculates illustrative net grid exchange:

```
P_grid = P_native + P_G2V + P_BESS_charge - P_PV - P_V2G - P_BESS_discharge
```

Positive values indicate import; negative values indicate export. Synthetic PV and assumed charge/discharge commands are clipped by simplified energy and power bounds. This is not optimal dispatch, a power-flow solution or a proof of feeder safety. Real integration requires verified SOC, EV availability, inverter limits, protective settings and electrical constraints.

## EPLAN

The wider project includes EPLAN electrical documentation. Add only team-authored, approved schematics and exports when available.
