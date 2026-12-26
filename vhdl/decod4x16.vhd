-- Reconstructed 4-to-16 one-hot decoder using TWO 3-to-8 decoders.
-- Bit order matches the Lab 6 report's OP column: S0=8000, S1=4000,
-- S2=2000, ... S8=0080, ... S15=0001.
library ieee;
use ieee.std_logic_1164.all;

entity decod4x16 is
    port (
        p  : in  std_logic_vector(3 downto 0);
        OP : out std_logic_vector(15 downto 0)
    );
end entity decod4x16;

architecture structural of decod4x16 is
    signal low_group, high_group : std_logic_vector(7 downto 0);
begin
    LOW_DEC: entity work.decod3x8(rtl)
        port map (enable => not p(3), sel => p(2 downto 0), Y => low_group);

    HIGH_DEC: entity work.decod3x8(rtl)
        port map (enable => p(3), sel => p(2 downto 0), Y => high_group);

    MAP_BITS: for i in 0 to 7 generate
        OP(15-i) <= low_group(i);
        OP(7-i)  <= high_group(i);
    end generate MAP_BITS;
end architecture structural;
