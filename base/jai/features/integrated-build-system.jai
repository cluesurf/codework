#import "Basic";
#import "Compiler";

build :: () {
    workspace := compiler_create_workspace("greet-cli");
    if !workspace return;

    options := get_build_options(workspace);
    options.output_executable_name = "greet-cli";
    set_build_options(options, workspace);

    add_build_file("main.jai", workspace);
    set_build_options_dc(.{ do_output = false });
}

#run build();
