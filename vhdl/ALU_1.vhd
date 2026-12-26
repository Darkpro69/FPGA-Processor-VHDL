-- COE328 Lab 6 reconstructed ALU_1: Problem Set 1.
-- One-hot OP mapping follows the microcode table in the lab report.
-- R2 = upper nibble, R1 = lower nibble; Neg indicates negative subtraction.
-- Arithmetic wraps modulo 256, as this is an 8-bit datapath.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU_1 is
    port (
        A, B       : in  std_logic_vector(7 downto 0);
        OP         : in  std_logic_vector(15 downto 0);
        R1, R2     : out std_logic_vector(3 downto 0);
        Neg        : out std_logic
    );
end entity ALU_1;

architecture rtl of ALU_1 is
begin
    process (A, B, OP)
        variable result : std_logic_vector(7 downto 0);
        variable neg_v  : std_logic;
    begin
        result := (others => '0');
        neg_v  := '0';
        case OP is
            when x"8000" => result := std_logic_vector(unsigned(A) + unsigned(B));
            when x"4000" =>
                result := std_logic_vector(unsigned(A) - unsigned(B));
                if unsigned(A) < unsigned(B) then neg_v := '1'; end if;
            when x"2000" => result := not A;
            when x"1000" => result := not (A and B);
            when x"0800" => result := not (A or B);
            when x"0400" => result := A and B;
            when x"0200" => result := A xor B;
            when x"0100" => result := A or B;
            when x"0080" => result := A xnor B;
            when others  => null;
        end case;
        R1  <= result(3 downto 0);
        R2  <= result(7 downto 4);
        Neg <= neg_v;
    end process;
end architecture rtl;
