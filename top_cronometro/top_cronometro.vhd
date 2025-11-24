library ieee;
use ieee.std_logic_1164.all;

entity top_cronometro is
    port (
        CLOCK_50 : in  std_logic;
        KEY0     : in  std_logic;   -- Start/Stop
        KEY1     : in  std_logic;   -- Reset

        HEX0     : out std_logic_vector(6 downto 0);
        HEX1     : out std_logic_vector(6 downto 0);
        HEX2     : out std_logic_vector(6 downto 0);
        HEX3     : out std_logic_vector(6 downto 0);

        LEDG     : out std_logic_vector(3 downto 0)
    );
end entity top_cronometro;

architecture rtl of top_cronometro is

    signal reset_n       : std_logic;
    signal key0_sync     : std_logic;
    signal start_pulse   : std_logic;
    signal tick_1Hz      : std_logic;

    signal mm_tens_s  : std_logic_vector(3 downto 0);
    signal mm_units_s : std_logic_vector(3 downto 0);
    signal ss_tens_s  : std_logic_vector(3 downto 0);
    signal ss_units_s : std_logic_vector(3 downto 0);
    signal max_reached_s : std_logic;

    signal enable_count_s : std_logic;
    signal clear_time_s   : std_logic;
    signal state_debug_s  : std_logic_vector(1 downto 0);

begin

    reset_n <= KEY1;

    u_clkdiv: entity work.clock_divider
        generic map (
            G_DIVISOR => 5  -- '50000000' para a simulação real e para simulação no wf, usar 5
        )
        port map (
            clk     => CLOCK_50,
            reset_n => reset_n,
            tick    => tick_1Hz
        );

    key0_sync <= not KEY0;

    u_edge: entity work.edge_detector
        port map (
            clk       => CLOCK_50,
            reset_n   => reset_n,
            btn_in    => key0_sync,
            pulse_out => start_pulse
        );

    u_cnt: entity work.bcd_counter
        port map (
            clk        => CLOCK_50,
            reset_n    => reset_n,
            enable     => tick_1Hz and enable_count_s,
            clear      => clear_time_s,
            mm_tens    => mm_tens_s,
            mm_units   => mm_units_s,
            ss_tens    => ss_tens_s,
            ss_units   => ss_units_s,
            max_reached=> max_reached_s
        );

    u_fsm: entity work.fsm_cronometro
        port map (
            clk         => CLOCK_50,
            reset_n     => reset_n,
            start_pulse => start_pulse,
            reset_btn   => not KEY1,
            max_reached => max_reached_s,

            enable_count => enable_count_s,
            clear_time   => clear_time_s,
            state_debug  => state_debug_s
        );

    u_hex0: entity work.bcd_to_7seg
        port map (
            bcd => ss_units_s,
            seg => HEX0
        );

    u_hex1: entity work.bcd_to_7seg
        port map (
            bcd => ss_tens_s,
            seg => HEX1
        );

    u_hex2: entity work.bcd_to_7seg
        port map (
            bcd => mm_units_s,
            seg => HEX2
        );

    u_hex3: entity work.bcd_to_7seg
        port map (
            bcd => mm_tens_s,
            seg => HEX3
        );

    LEDG(1 downto 0) <= state_debug_s;
    LEDG(2) <= enable_count_s;
    LEDG(3) <= max_reached_s;

end architecture rtl;