library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
port(
Clock : in std_logic;
A, B : in unsigned(7 downto 0);
student_id : in unsigned(3 downto 0);
OP : in unsigned(0 to 15);
Neg : out std_logic;
R1 : out unsigned(3 downto 0);
R2 : out unsigned(3 downto 0)
);
end ALU;

architecture calculation of ALU is

signal Reg1, Reg2, Result : unsigned(7 downto 0)
:= (others => '0');

begin

Reg1 <= A;
Reg2 <= B;

process(Clock)
begin
if (rising_edge(Clock)) then
Neg <= '0';

case OP is

when "0000000000000001" =>
-- Addition
Result <= Reg1 + Reg2;

when "0000000000000010" =>
-- Subtraction
Result <= Reg1 - Reg2;
if Reg1 < Reg2 then
Neg <= '1';
end if;

when "0000000000000100" =>
-- Inverse of A
Result <= not Reg1;

when "0000000000001000" =>
-- Boolean NAND
Result <= not (Reg1 and Reg2);

when "0000000000010000" =>
-- Boolean NOR
Result <= not (Reg1 or Reg2);

when "0000000000100000" =>
-- Boolean AND
Result <= Reg1 and Reg2;

when "0000000001000000" =>
-- Boolean XOR
Result <= Reg1 xor Reg2;

when "0000000010000000" =>
-- Boolean OR
Result <= Reg1 or Reg2;

when "0000000100000000" =>
-- Boolean XNOR
Result <= not (Reg1 xor Reg2);

when others =>
Result <= "11101110";

end case;
end if;
end process;

R1 <= Result(3 downto 0);
R2 <= Result(7 downto 4);

end calculation;
