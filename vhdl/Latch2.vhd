-- Reconstructed COE328 Lab 6 design, not the original submitted source.
-- Clocked 8-bit operand B register; asynchronous active-low reset.
library ieee;
use ieee.std_logic_1164.all;

entity Latch2 is
    port (
        Clock  : in  std_logic;
        Resetn : in  std_logic;
        B      : in  std_logic_vector(7 downto 0);
        Q      : out std_logic_vector(7 downto 0)
    );
end entity Latch2;

architecture rtl of Latch2 is
    signal stored : std_logic_vector(7 downto 0) := (others => '0');
begin
    process (Clock, Resetn)
    begin
        if Resetn = '0' then
            stored <= (others => '0');
        elsif rising_edge(Clock) then
            stored <= B;
        end if;
    end process;
    Q <= stored;
end architecture rtl;
