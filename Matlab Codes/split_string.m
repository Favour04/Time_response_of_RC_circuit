function [command, values] = split_string(raw_packet)
    % Parse packet into command string and numeric values array
    % Format: 'START,4357346453,0,1,2,...,100'
    % Returns: command string and 119 numeric values
    
    % Preallocate numeric array (119 values after the command)
    values = zeros(119, 1);
    
    % Parse the packet
    start_pos = 1;
    field_count = 0;
    
    % Add comma at the end
    raw_packet = [raw_packet, ','];
    
    for i = 1:length(raw_packet)
        if raw_packet(i) == ','
            field_count = field_count + 1;
            field_content = raw_packet(start_pos:i-1);
            
            if field_count == 1
                % First field is the command (e.g., 'START')
                command = field_content;
            else
                % Subsequent fields are numeric
                % Convert string to number (you might need str2double for code generation)
                values(field_count - 1) = str2double(field_content);
            end
            
            start_pos = i + 1;
        end
    end
end