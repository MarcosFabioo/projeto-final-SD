library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clock_divider is
    generic (
        G_DIVISOR : natural := 5  -- usar '50000000' para a simulação real (50 MHz -> 1 Hz)
    );
    port (
        clk     : in  std_logic;
        reset_n : in  std_logic;
        tick    : out std_logic
    );
end entity clock_divider;

architecture rtl of clock_divider is
    signal counter : unsigned(25 downto 0) := (others => '0');
begin

    process(clk, reset_n)
    begin
        if reset_n = '0' then
            counter <= (others => '0');
            tick    <= '0';
        elsif rising_edge(clk) then
            if counter = to_unsigned(G_DIVISOR - 1, counter'length) then
                counter <= (others => '0');
                tick    <= '1';
            else
                counter <= counter + 1;
                tick    <= '0';
            end if;
        end if;
    end process;

end architecture rtl;