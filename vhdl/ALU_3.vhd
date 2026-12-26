-- COE328 Lab 6 reconstructed ALU_3: Problem 3(b).
-- Retains ALU_1's original nine instructions; adds even/odd indicator
-- for the current FSM digit. Result="0001" => y, "0000" => n.
library ieee;
use ieee.std_logic_1164.all;

entity ALU_3 is
    port (
        A, B       : in  std_logic_vector(7 downto 0);
        OP         : in  std_logic_vector(15 downto 0);
        student_id : in  std_logic_vector(3 downto 0);
        R1, R2     : out std_logic_vector(3 downto 0);
        Neg        : out std_logic;
        Result     : out std_logic_vector(3 downto 0)
    );
end entity ALU_3;

architecture structural of ALU_3 is
begin
    CORE: entity work.ALU_1(rtl)
        port map (A => A, B => B, OP => OP, R1 => R1, R2 => R2, Neg => Neg);

    Result <= "0001" when student_id(0) = '0' else "0000";
end architecture structural;
