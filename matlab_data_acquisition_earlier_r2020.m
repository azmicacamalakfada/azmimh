clc;
clear;
%% INITAL DATA 

fs = 2000;

%% DISCOVER DAQ DEVICE

devices = daq.getDevices;

%% CREATE SESSION

s = daq.createSession('ni');

%% ADD ANALOG INPUT CHANNEL

ch  = addAnalogInputChannel(s,'cDAQ1Mod1', 0, 'Bridge');

%% SET BRIDGE MODE CONFIGURATION

ch.BridgeMode = 'Full'; %Full BRIDGE MODE

ch.NominalBridgeResistance = 700; %LTH-350 NOMINAL

ch.ExcitationVoltage = 10; %SET EXCITATION VOLTAGE 

ch.ExcitationSource = 'Internal'; 

ch.Sensitivity = 0.008609;

%% SET SAMPLING RATE AND DURATION

s.Rate = fs;

s.DurationInSeconds = 10; % Scan duration

%% START SCANNING
[data,time] = s.startForeground;

% %% PLOTTING

figure(1)
plot(time, data)


%END OF SCRIPT