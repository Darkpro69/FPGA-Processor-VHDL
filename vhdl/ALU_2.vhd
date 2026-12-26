-- COE328 Lab 6 reconstructed ALU_2: Problem 2(b).
-- Nine microcode functions match Table 6 of the lab report.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU_2 is
    port (
        A, B       : in  std_logic_vector(7 downto 0);
        OP         : in  std_logic_vector(15 downto 0);
        R1, R2     : out std_logic_vector(3 downto 0);
        Neg        : out std_logic
    );
end entity ALU_2;

architecture rtl of ALU_2 is
begin
    process (A, B, OP)
        variable result : std_logic_vector(7 downto 0);
        variable neg_v  : std_logic;
    begin
        result := (others => '0');
        neg_v  := '0';
        case OP is
            when x"8000" =>  -- Swap upper and lower nibbles of A
                result := A(3 downto 0) & A(7 downto 4);
            when x"4000" =>  -- A OR B
                result := A or B;
            when x"2000" =>  -- B - 5
                result := std_logic_vector(unsigned(B) - to_unsigned(5, 8));
                if unsigned(B) < 5 then neg_v := '1'; end if;
            when x"1000" =>  -- NOT A
                result := not A;
            when x"0800" =>  -- Reverse all eight bits in A
                for i in 0 to 7 loop
                    result(7-i) := A(i);
                end loop;
            when x"0400" =>  -- MAX(A, B), unsigned
                if unsigned(A) >= unsigned(B) then
                    result := A;
                else
                    result := B;
                end if;
            when x"0200" =>  -- A - B
                result := std_logic_vector(unsigned(A) - unsigned(B));
                if unsigned(A) < unsigned(B) then neg_v := '1'; end if;
            when x"0100" =>  -- A XNOR B
                result := A xnor B;
            when x"0080" =>  -- Rotate B left by 3 bits
                result := B(4 downto 0) & B(7 downto 5);
            when others => null;
        end case;
        R1  <= result(3 downto 0);
        R2  <= result(7 downto 4);
        Neg <= neg_v;
    end process;
end architecture rtl;
