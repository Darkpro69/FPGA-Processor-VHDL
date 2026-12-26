-- Active-low approximate lowercase y/n for 7-segment display.
-- Port order HEX(6 downto 0) = g f e d c b a.
library ieee;
use ieee.std_logic_1164.all;

entity sseg_yesno is
    port (
        Result : in  std_logic_vector(3 downto 0);
        HEX    : out std_logic_vector(6 downto 0)
    );
end entity sseg_yesno;

architecture rtl of sseg_yesno is
begin
    with Result select
        HEX <= "0010001" when "0001",  -- y (segments b,c,d,f,g)
               "0101011" when "0000",  -- n (segments c,e,g)
               "1111111" when others;
end architecture rtl;
