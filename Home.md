# Welcome to the GCSAL Wiki

## Summary
The Global Climate Statistical Analysis Library (GCSAL) allows one to view climate statistics formulated from over 60 years of radiosonde data from weather balloons launched at more than 3000 locations around the world! The GCSAL efficiently
processes and compresses the 80 GB of raw text data into 17 GB of data in the h5 hierarchical file format. It provides a simple MATLAB interface to access the vast quantities of climate data. One can view statistical distributions and
perform statistical operations on the following quantities from sea level to 30 km altitude: wind speed, wind direction, temperature, pressure, dewpoint depression, and relative humidity.

GCSAL is a software package written in MATLAB that allows the user to
* automatically download the Integrated Global Radiosonde Archive (IGRA) raw text data from the NOAA website,
* efficiently process and save the data in an h5 hierarchical file,
* quickly access the data, aggregate statistics, and generate plots.

## Station Search
One can filter the radiosonde climate data from specific stations.  For example, the station search function allows one to find stations by latitude and longitude and by countries.  It also supports advanced operations such as union and intersection of station sets and filter by regular expression.  Below is a sample plot of all the radiosonde launch stations in some of the [internet.org](http://www.internet.org) countries that are within +/- 35 deg latitude.

![Figure: radiosonde launch stations in some of the internet.org countries that are within +/- 35 deg latitude](images/stations.png)

## Data Query
Once a set of stations is specified, one can query the database to obtain the climate data on altitude, wind speed, wind direction, atmospheric pressure, temperature, relative humidity, and dewpoint depression.  One can also narrow down the data query by providing additional constraints such as the time of day, months, and years the data was collected.  Below is a sample histogram of the number of measurements taken in December between 12 am and 6 am and in the years 1960 to 2020.

![Figure: histogram of the number of measurements in December between 12 am and 6 am and from 1960 to 2020](images/occurs.png)

## Data Analysis

### One Dimensional Statistics

GCSAL provides functions for one dimensional and two-dimensional statistical data analysis.  The function plots the histogram, pdf, and cdf of the climate data.  The user can specify data filters using any data fields in a measurement, for example, altitude range, temperature bound, time of day, month, year, etc.  Below is a sample plot of wind speed statistics in December between 12 am and 6 am at 18—20 km altitude.

![Figure: statistical plot of wind speed in December between 12 am and 6 am at 18 — 20 km altitude](images/one_dim.png)

### Two Dimensional Statistics

Similar to one-dimensional data analysis, two-dimensional data analysis and plot are supported with a single function call.  Below is a sample statistical plot of wind speed versus altitude in December between 12 am and 6 am.

![Figure: statistical plot of wind speed versus altitude in December between 12 am and 6 am](images/two_dim.png)

### Higher Dimensional Statistics

Higher dimensional data query and statistical counting are supported in code, but no plots are automatically generated.  The user has to create customized plots for visualizing higher dimensional statistics.
