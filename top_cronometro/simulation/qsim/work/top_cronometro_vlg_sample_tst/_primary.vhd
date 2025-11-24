library verilog;
use verilog.vl_types.all;
entity top_cronometro_vlg_sample_tst is
    port(
        CLOCK_50        : in     vl_logic;
        KEY0            : in     vl_logic;
        KEY1            : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end top_cronometro_vlg_sample_tst;
