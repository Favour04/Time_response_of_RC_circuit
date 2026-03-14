%% STM32 Real-Time DAQ Receiver  
clear; clc; 
% 1. Setup Serial 
port = "COM27"; % Ensure this is your port 
baud = 115200; 
device = serialport(port, baud); 
configureTerminator(device, "lf"); 
% 2. Setup Figure 
fig = figure('Name', 'STM32 DAQ: Voltage vs Time'); 
h = animatedline('Color', 'b', 'LineWidth', 1.5); 
grid on; 
xlabel('Time (Seconds)');  
ylabel('Voltage (V)'); s
title('Live Sensor Data'); 
% 3. Reading Loop 
stopwatch = tic; % Start a timer 
while ishandle(fig) 
data = readline(device);  
if strlength(data) > 0 
parts = strsplit(data, ' '); 
if numel(parts) >= 2 
v = str2double(parts(2)); 
if ~isnan(v) 
% FIX: Use elapsed time (seconds) instead of datetime 
currentTime = toc(stopwatch);  
addpoints(h, currentTime, v);  
% Optional: Scroll the x-axis to show only the last 5 seconds 
if currentTime > 5 
xlim([currentTime-5, currentTime]); 
end 
drawnow limitrate; 
end 
end 
end 
end 
clear device;