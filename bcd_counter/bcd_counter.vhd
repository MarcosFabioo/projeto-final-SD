library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bcd_counter is
    port (
        clk        : in  std_logic;
        reset_n    : in  std_logic;
        enable     : in  std_logic;  
        clear      : in  std_logic;  

        mm_tens    : out std_logic_vector(3 downto 0);
        mm_units   : out std_logic_vector(3 downto 0);
        ss_tens    : out std_logic_vector(3 downto 0);
        ss_units   : out std_logic_vector(3 downto 0);

        max_reached: out std_logic
    );
end entity bcd_counter;

architecture rtl of bcd_counter is

    signal r_mm_tens  : unsigned(3 downto 0) := (others => '0');
    signal r_mm_units : unsigned(3 downto 0) := (others => '0');
    signal r_ss_tens  : unsigned(3 downto 0) := (others => '0');
    signal r_ss_units : unsigned(3 downto 0) := (others => '0');

begin

    process(clk, reset_n)
        variable is_max : boolean;
    begin
        if reset_n = '0' then
            r_mm_tens  <= (others => '0');
            r_mm_units <= (others => '0');
            r_ss_tens  <= (others => '0');
            r_ss_units <= (others => '0');

        elsif rising_edge(clk) then

            if clear = '1' then
                r_mm_tens  <= (others => '0');
                r_mm_units <= (others => '0');
                r_ss_tens  <= (others => '0');
                r_ss_units <= (others => '0');

            elsif enable = '1' then

                is_max := (r_mm_tens  = to_unsigned(5, 4) and
                           r_mm_units = to_unsigned(9, 4) and
                           r_ss_tens  = to_unsigned(5, 4) and
                           r_ss_units = to_unsigned(9, 4));

                if not is_max then

                    if r_ss_units = to_unsigned(9, 4) then
                        r_ss_units <= (others => '0');

                        if r_ss_tens = to_unsigned(5, 4) then
                            r_ss_tens <= (others => '0');

                            if r_mm_units = to_unsigned(9, 4) then
                                r_mm_units <= (others => '0');

                                if r_mm_tens < to_unsigned(5, 4) then
                                    r_mm_tens <= r_mm_tens + 1;
                                end if;

                            else
                                r_mm_units <= r_mm_units + 1;
                            end if;

                        else
                            r_ss_tens <= r_ss_tens + 1;
                        end if;

                    else
                        r_ss_units <= r_ss_units + 1;
                    end if;

                end if; 

            end if;

        end if; 
    end process;

    mm_tens   <= std_logic_vector(r_mm_tens);
    mm_units  <= std_logic_vector(r_mm_units);
    ss_tens   <= std_logic_vector(r_ss_tens);
    ss_units  <= std_logic_vector(r_ss_units);

    max_reached <= '1' when (r_mm_tens  = to_unsigned(5,4) and
                             r_mm_units = to_unsigned(9,4) and
                             r_ss_tens  = to_unsigned(5,4) and
                             r_ss_units = to_unsigned(9,4))
                   else '0';

end architecture rtl;