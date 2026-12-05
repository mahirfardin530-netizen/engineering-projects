model = 'IEEE_9_Bus_System';

open_system(model);
load_system('powerlib');

faultBlock = [model '/Three-Phase Fault'];

% Delete old block if it already exists
if exist_block(faultBlock)
    delete_block(faultBlock);
end

% Add new fault block
add_block( ...
    'powerlib/Elements/Three-Phase Fault', ...
    faultBlock, ...
    'Position', [1350 420 1420 480]);

set_param(faultBlock, ...
    'SwitchTimes', '[0.2 0.35]', ...
    'FaultResistance', '0.001', ...
    'GroundResistance', '0.001');

save_system(model);

disp('Fault block added successfully');

% Helper function
function tf = exist_block(blockname)
    try
        get_param(blockname,'Handle');
        tf = true;
    catch
        tf = false;
    end
end