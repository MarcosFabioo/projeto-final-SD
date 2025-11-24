library ieee;
use ieee.std_logic_1164.all;

entity edge_detector is
    port (
        clk      : in  std_logic;
        reset_n  : in  std_logic;
        btn_in   : in  std_logic; 
        pulse_out: out std_logic   
    );
end entity edge_detector;

architecture rtl of edge_detector is
    signal btn_sync_0 : std_logic := '1';
    signal btn_sync_1 : std_logic := '1';
begin

    process(clk, reset_n)
    begin
        if reset_n = '0' then
            btn_sync_0 <= '1';
            btn_sync_1 <= '1';
        elsif rising_edge(clk) then
            btn_sync_0 <= btn_in;
            btn_sync_1 <= btn_sync_0;
        end if;
    end process;

    pulse_out <= '1' when (btn_sync_1 = '1' and btn_sync_0 = '0') else '0';

end architecture rtl;