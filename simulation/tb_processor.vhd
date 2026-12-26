-- Self-checking simulation testbench for RECONSTRUCTED Lab 6 sources.
-- This does not claim to reproduce the original Quartus waveform file.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_processor is
end entity tb_processor;

architecture sim of tb_processor is
    signal Clock    : std_logic := '0';
    signal Resetn   : std_logic := '0';
    signal data_in  : std_logic := '1';
    signal ALU_Mode : std_logic_vector(1 downto 0) := "00";
    signal A        : std_logic_vector(7 downto 0) := x"17";
    signal B        : std_logic_vector(7 downto 0) := x"06";

    signal current_state, student_id : std_logic_vector(3 downto 0);
    signal OP : std_logic_vector(15 downto 0);
    signal R1, R2 : std_logic_vector(3 downto 0);
    signal Neg : std_logic;
    signal HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : std_logic_vector(6 downto 0);

    type byte_array is array (0 to 8) of std_logic_vector(7 downto 0);
    constant EXPECTED_ALU1 : byte_array :=
        (x"1D", x"11", x"E8", x"F9", x"E8", x"06", x"11", x"17", x"EE");
    constant EXPECTED_ALU2 : byte_array :=
        (x"71", x"17", x"01", x"E8", x"E8", x"17", x"11", x"EE", x"30");
    type digit_array is array (0 to 8) of integer;
    constant EXPECTED_DIGIT : digit_array := (5, 0, 1, 3, 6, 0, 1, 3, 4);

    function concat_nibbles(h : std_logic_vector(3 downto 0);
                            l : std_logic_vector(3 downto 0))
                            return std_logic_vector is
    begin
        return h & l;
    end function;
begin
    DUT: entity work.FPGA_Processor(structural)
        port map (
            Clock => Clock, Resetn => Resetn, data_in => data_in,
            ALU_Mode => ALU_Mode, A => A, B => B,
            current_state => current_state, student_id => student_id,
            OP => OP, R1 => R1, R2 => R2, Neg => Neg,
            HEX0 => HEX0, HEX1 => HEX1, HEX2 => HEX2,
            HEX3 => HEX3, HEX4 => HEX4, HEX5 => HEX5
        );

    STIMULUS: process
        variable idx : integer;
    begin
        Resetn <= '0';
        wait for 4 ns;
        assert current_state = x"0" and student_id = x"5"
            report "Reset: FSM must start at S0, digit 5" severity failure;

        Resetn <= '1';

        -- The first rising edge captures A=17, B=06 and advances to S1.
        -- After 9 edges the FSM wraps back to S0; check both ALU variants
        -- at each of the nine control states.
        for edge_count in 1 to 9 loop
            Clock <= '1';
            wait for 2 ns;
            idx := edge_count mod 9;
            assert current_state = std_logic_vector(to_unsigned(idx, 4))
                report "FSM state mismatch" severity failure;
            assert student_id = std_logic_vector(to_unsigned(EXPECTED_DIGIT(idx), 4))
                report "FSM digit mismatch" severity failure;
            assert OP = std_logic_vector(shift_right(to_unsigned(32768, 16), idx))
                report "Microcode decoder mismatch" severity failure;

            ALU_Mode <= "00";
            wait for 1 ns;
            assert concat_nibbles(R2, R1) = EXPECTED_ALU1(idx)
                report "ALU_1 result mismatch" severity failure;

            ALU_Mode <= "01";
            wait for 1 ns;
            assert concat_nibbles(R2, R1) = EXPECTED_ALU2(idx)
                report "ALU_2 result mismatch" severity failure;

            ALU_Mode <= "10";
            wait for 1 ns;
            assert concat_nibbles(R2, R1) = EXPECTED_ALU1(idx)
                report "ALU_3 must retain ALU_1 operations" severity failure;

            if (EXPECTED_DIGIT(idx) mod 2) = 0 then
                assert HEX4 = "0010001" report "Even digit should show y" severity failure;
            else
                assert HEX4 = "0101011" report "Odd digit should show n" severity failure;
            end if;

            Clock <= '0';
            wait for 2 ns;
        end loop;

        assert false report "PASS: all 9 states and ALU_1/2/3 checks passed"
            severity note;
        wait;
    end process;
end architecture sim;
