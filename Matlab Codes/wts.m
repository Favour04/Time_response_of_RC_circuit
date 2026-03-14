%% STM32 Real-Time DAQ with TIME STAMP Receiver
clear; clc;

% 1. Setup Serial
port = "COM27"; % Ensure this is your port
baud = 115200;
device = serialport(port, baud);
configureTerminator(device, "lf");

% --- CONFIGURATION ---
durationSeconds = 10; % Set your experiment length here (10 or 15)
totalTime = [];
totalVoltage = [];
tStart = -1; 
isDAQRunning = true;
hLine = animatedline('Color', 'b', 'LineWidth', 1.5);
grid on; xlabel('Time (s)'); ylabel('Voltage (V)');

fprintf('Starting %d-second DAQ...\n', durationSeconds);

while isDAQRunning
    rawString = readline(device);
    
    if startsWith(rawString, "START")
        parts = strsplit(rawString, ',');
        tFinishRaw = str2double(parts{2}); 
        
        % Capture the very first timestamp as T-Zero
        if tStart == -1
            tStart = tFinishRaw - 99000; % Start of the first block
        end
        
        % Calculate Elapsed Time based on Hardware Clock
        elapsedTime = (tFinishRaw - tStart) / 1000000;
        
        % --- THE STOP CONDITION ---
        if elapsedTime >= durationSeconds
            isDAQRunning = false; % This will exit the loop
            fprintf('Target duration reached. Stopping...\n');
        end
        
        % --- DATA PROCESSING (Same as before) ---
        rawADC = str2double(parts(3:102));
        offsets_us = (99:-1:0) * 1000;
        currentBlockTime = (tFinishRaw - tStart - offsets_us) / 1000000;
        currentBlockVolt = rawADC * (3.3 / 4095);
        
        % Append to Master Arrays
        totalTime = [totalTime; currentBlockTime'];
        totalVoltage = [totalVoltage; currentBlockVolt'];
        
        % Update Plot
        addpoints(hLine, currentBlockTime, currentBlockVolt);
        drawnow limitrate;
    end
end

% Final Plot Formatting
title(sprintf('Final Dataset: %d Seconds', durationSeconds));
xlim([0 durationSeconds]); % Fix the X-axis to the exact experiment time
grid on;

% The loop has ended, now you have a clean 15-second dataset
fprintf('Data collection complete. Total samples: %d\n', length(totalTime));
