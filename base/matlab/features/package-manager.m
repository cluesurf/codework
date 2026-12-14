% MATLAB buildfile.m + matlab.addons.toolbox packaging manifest for "hello-demo"
% Run with: buildtool package
function plan = buildfile
    plan = buildplan(localfunctions);
    plan.DefaultTasks = "package";
end

function packageTask(~)
    opts = matlab.addons.toolbox.ToolboxOptions(".", "hello-demo");
    opts.ToolboxName = "hello-demo";
    opts.ToolboxVersion = "1.0.0";
    matlab.addons.toolbox.packageToolbox(opts);
end
