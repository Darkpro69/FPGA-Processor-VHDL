-- Reconstructed from COE328 Lab 6 report: nine control states S0..S8.
-- The nine 4-bit digits are those documented in the report.
-- 'data_in' is retained for compatibility but not used to gate transitions,
-- as stated in the report's FSM description.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity FSM is
    port (
        Clock         : in  std_logic;
        Resetn        : in  std_logic;
        data_in       : in  std_logic;
        current_state : out std_logic_vector(3 downto 0);
        student_id    : out std_logic_vector(3 downto 0)
    );
end entity FSM;

architecture rtl of FSM is
    signal state_number : integer range 0 to 8 := 0;
begin
    process (Clock, Resetn)
    begin
        if Resetn = '0' then
            state_number <= 0;
        elsif rising_edge(Clock) then
            if state_number = 8 then
                state_number <= 0;
            else
                state_number <= state_number + 1;
            end if;
        end if;
    end process;

    current_state <= std_logic_vector(to_unsigned(state_number, 4));

    with state_number select
        student_id <=
            "0101" when 0,  -- S0: 5
            "0000" when 1,  -- S1: 0
            "0001" when 2,  -- S2: 1
            "0011" when 3,  -- S3: 3
            "0110" when 4,  -- S4: 6
            "0000" when 5,  -- S5: 0
            "0001" when 6,  -- S6: 1
            "0011" when 7,  -- S7: 3
            "0100" when 8;  -- S8: 4
end architecture rtl;
