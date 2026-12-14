entity platform_path is
    generic (
        IS_WINDOWS : boolean := false
    );
    port (
        separator : out character
    );
end entity platform_path;

architecture rtl of platform_path is
begin
    -- Elaboration selects only the matching branch and omits inactive hardware.
    sep_gen : if IS_WINDOWS generate
        separator <= '\';
    else generate
        separator <= '/';
    end generate sep_gen;
end architecture rtl;
