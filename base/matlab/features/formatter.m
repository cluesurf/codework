% Official MATLAB Editor API formats and indents files deterministically:
% doc = matlab.desktop.editor.openDocument("greet.m");
% doc.smartIndentContents();
% doc.save();

assert(greet("Ada") == "Hello, Ada!");

function message = greet(name)
    arguments
        name (1,1) string
    end
    message = "Hello, " + name + "!";
end
