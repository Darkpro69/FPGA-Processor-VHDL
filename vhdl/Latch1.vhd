-- Reconstructed COE328 Lab 6 design, not the original submitted source.
-- Clocked 8-bit operand A register; asynchronous active-low reset.
library ieee;
use ieee.std_logic_1164.all;

entity Latch1 is
    port (
        Clock  : in  std_logic;
        Resetn : in  std_logic;
        A      : in  std_logic_vector(7 downto 0);
        Q      : out std_logic_vector(7 downto 0)
    );
end entity Latch1;

architecture rtl of Latch1 is
    signal stored : std_logic_vector(7 downto 0) := (others => '0');
begin
    process (Clock, Resetn)
    begin
        if Resetn = '0' then
            stored <= (others => '0');
        elsif rising_edge(Clock) then
            stored <= A;
        end if;
    end process;
    Q <= stored;
end architecture rtl;
