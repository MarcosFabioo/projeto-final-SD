library verilog;
use verilog.vl_types.all;
entity top_cronometro is
    port(
        CLOCK_50        : in     vl_logic;
        KEY0            : in     vl_logic;
        KEY1            : in     vl_logic;
        HEX0            : out    vl_logic_vector(6 downto 0);
        HEX1            : out    vl_logic_vector(6 downto 0);
        HEX2            : out    vl_logic_vector(6 downto 0);
        HEX3            : out    vl_logic_vector(6 downto 0);
        LEDG            : out    vl_logic_vector(3 downto 0)
    );
end top_cronometro;
