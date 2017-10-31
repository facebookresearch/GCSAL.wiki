% This example file goes through the most commonly used function of the
% Global Climate Statistical Analysis Library class. The examples show you
% can do analysis of the probability distributions of different atmospheric
% data based on location and time of day or time of year.

% Copyright (c) 2017-present, Facebook, Inc.
% All rights reserved.
%
% This source code is licensed under the BSD-style license found in the
% LICENSE file in the root directory of this source tree. An additional grant
% of patent rights can be found in the PATENTS file in the same directory.


%% Step 1 is to download the source .h5 file and set up your paths correctly

clear; close all; clc;

% The gcsal.h5 and gcsal.h5.info.mat files are available for download from the
% website and should be placed in the h5_data directory.

%%%%%%%%%%%%%% CHANGE THESE %%%%%%%%%%%%%%%%%%
% Set this to wherever you put the gcsal.h5 file and gcsal.h5.info.mat
% files downloaded from dropbox
h5_dir = './h5_data/';

% Directory to code. The folder +GCSAL which contains this file should be
% in this directory
codebase_dir = './';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Full path to .mat file with h5 info
h5_file = fullfile(h5_dir, 'gcsal.h5');
h5_mat_file = [h5_file '.info.mat'];

% Set up Matlab path
addpath(genpath(codebase_dir))

%% Load GCSAL object from .mat file

% This requires about 6 gb of RAM just to hold all of the header
% information in memory

% Normally you should load the GCSAL object from the .mat file but if it
% doesn't exist on your path you can use the .h5 file. After using the .h5
% file a .mat file will be created automatically for subsequent use
if ~exist(h5_mat_file, 'file')
    g = GCSAL.GCSAL(h5_file);
else
    g = GCSAL.GCSAL(h5_mat_file);
    g.h5_fname = h5_file;
end

% Introduction: Printout the list of variables that are in the header data
% and the entries data.
% header data is for a single balloon launch - things like time, date, and location
% entries data is the measurements of the baloon - wind speed, pressure, etc.
g.defs.header.params
g.defs.entries.params

% For more details look at a single parameter
g.defs.entries.params.wspd
g.defs.entries.params.gph


%% Stations_search

% Find stations from internet.org countries
country_names = {'Mexico', 'Brazil','Algeria', 'Burkina Faso', 'Ghana', 'Niger',...
           'Nigeria',  'Egypt', 'Sudan', 'Ethiopia', 'Uganda',...
           'Kenya', 'Tanzania', 'Madagascar', 'India', 'Sri Lanka',...
           'Nepal', 'Bangladesh','Myanmar', 'Thailand', 'Vietnam', 'Cambodia',...
           'Ukraine', 'Uzbekistan', 'Turkey',...
           'Indonesia', 'Philippines'};

% Find stations in countries AND within 35 degrees of equator
stations = g.station_search('Countries', country_names, ...
    'LatLong', [-35 35 -180 180]);


%% Data query

% Get data corresponding only to measuresments taken in December between
% 12am and 6am and in the years 1960 to 2020
entries = g.query(stations, {'gph', 'wspd'}, ...
                  {'month', 'hour', 'year'}, ...
                  {12, [0 6], [1960 2020]});

% Plot distribution of years for the data in entries3
figure; histogram(vertcat(entries.year)); xlabel('Year'); ylabel('# of occurences');



%% One dimensional histograms

% Define custom bin_edges
bin_edges = 0:1:80;

% Now additionally filter on measurements taken in December
% between 0 and 6 am
[N, entries] = g.counts(stations, 'wspd', 'FilterFields', {'gph', 'month', 'hour'}, ...
    'FilterRanges', {[18 20], 12, [0 6]}, 'Edges', bin_edges);

%% Two dimensional histograms

% Do counts for data measured between 0am and 6am and in December
[N, entries] = g.counts2(stations, 'gph', 'wspd', ...
'FilterFields', {'hour', 'month'}, 'FilterRanges', {[0 6], 12});


%% N dimensional counts

% Make 5-dimensional count matrix with default bin edges and no filtering
resolutions = struct('fld', {'lat', 'lon', 'gph', 'month', 'wspd'});
N = g.countsN(stations, resolutions);

% Add custom bin edges to gph field and limit data to only data between 6
% and 10 am
resolutions(3).edges = 0:1:80;
N = g.countsN(stations, resolutions, 'FilterFields', {'hour'}, 'FilterRanges', [6 10]);


%% Clear cache
% To save RAM clear out the entries cache. The entries cache holds data for
% any data that has been loaded so far which makes it faster to the access
% the data subsequently but also uses up RAM;
g.clear_entries_cache();
