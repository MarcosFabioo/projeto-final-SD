library ieee;
use ieee.std_logic_1164.all;

entity fsm_cronometro is
    port (
        clk        : in  std_logic;
        reset_n    : in  std_logic;

        start_pulse: in  std_logic;
        reset_btn  : in  std_logic;

        max_reached: in  std_logic;

        enable_count : out std_logic;
        clear_time   : out std_logic;
        state_debug  : out std_logic_vector(1 downto 0)
    );
end entity fsm_cronometro;

architecture rtl of fsm_cronometro is

    type t_state is (IDLE, RUN, PAUSE, TIME_UP);
    signal state_reg, state_next : t_state;

begin

    process(clk, reset_n)
    begin
        if reset_n = '0' then
            state_reg <= IDLE;
        elsif rising_edge(clk) then
            state_reg <= state_next;
        end if;
    end process;

    process(state_reg, start_pulse, reset_btn, max_reached)
    begin
        enable_count <= '0';
        clear_time   <= '0';

        state_next   <= state_reg;

        case state_reg is

            when IDLE =>
                clear_time <= '1';

                if reset_btn = '1' then
                    state_next <= IDLE;
                elsif start_pulse = '1' then
                    state_next <= RUN;
                end if;

            when RUN =>
                enable_count <= '1';

                if reset_btn = '1' then
						  state_next <= IDLE;
					 elsif max_reached = '1' then
						  state_next <= TIME_UP;  -- chegou em 59:59 → trava
					 elsif start_pulse = '1' then
						  state_next <= PAUSE;
					 end if;
					 
				when PAUSE =>
                enable_count <= '0';

                if reset_btn = '1' then
                    state_next <= IDLE;
                elsif start_pulse = '1' then
                    state_next <= RUN;
                end if;

            when TIME_UP =>
                enable_count <= '0';
                clear_time   <= '0';

                if reset_btn = '1' then
                    state_next <= IDLE;
                end if;
        end case;
    end process;

    with state_reg select
        state_debug <= "00" when IDLE,
                       "01" when RUN,
                       "10" when PAUSE,
                       "11" when TIME_UP;

end architecture rtl;