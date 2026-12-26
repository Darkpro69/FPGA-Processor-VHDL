-- Reconstructed active-high one-hot 3-to-8 decoder.
-- Two instances are combined in decod4x16.vhd.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decod3x8 is
    port (
        enable : in  std_logic;
        sel    : in  std_logic_vector(2 downto 0);
        Y      : out std_logic_vector(7 downto 0)
    );
end entity decod3x8;

architecture rtl of decod3x8 is
begin
    process (enable, sel)
        variable word : std_logic_vector(7 downto 0);
    begin
        word := (others => '0');
        if enable = '1' then
            word(to_integer(unsigned(sel))) := '1';
        end if;
        Y <= word;
    end process;
end architecture rtl;
