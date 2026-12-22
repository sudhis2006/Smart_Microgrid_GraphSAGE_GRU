# Data

The included notebook generates a **synthetic demonstration dataset**, not measured electrical consumption. Run the notebook to create the hourly data for its six forecasting nodes, with 8,760 hours per consumer.

The data contain local IST timestamps, consumer identity, native load in kW, synthetic temperature and humidity, calendar variables, and assumed site metadata.

Generated datasets and model artifacts are intentionally excluded from Git. Retain the original notebooks and data-generation configuration to reproduce experiments. Do not publish measured records, consumer information or third-party datasets without authorization and appropriate licensing.

For operational forecasting, collect historical native-demand measurements, weather observations and archived weather forecasts, verified calendar data, feeder records and site metadata. Validate chronologically, keeping test targets out of training and model selection. Include residential demand explicitly before reporting results for the seven-consumer community.
