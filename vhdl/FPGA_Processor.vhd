-- Reconstructed top-level processor based on COE328 Lab 6 report.
-- This integrates the formerly separate ALU_1/2/3 experiments in one
-- selectable demonstration top-level; not the original Quartus .bdf design.
--
-- ALU_Mode: 00 = ALU_1, 01 = ALU_2, 10 = ALU_3 (others default ALU_1).
-- Input registers and FSM share the rising edge of Clock.
-- All HEX signals are ACTIVE-LOW and use bit order gfedcba.
-- No board pin assignments are included; those require the original .qsf.
library ieee;
use ieee.std_logic_1164.all;

entity FPGA_Processor is
    port (
        Clock         : in  std_logic;
        Resetn        : in  std_logic;
        data_in       : in  std_logic;
        ALU_Mode      : in  std_logic_vector(1 downto 0);
        A, B          : in  std_logic_vector(7 downto 0);
        current_state : out std_logic_vector(3 downto 0);
        student_id    : out std_logic_vector(3 downto 0);
        OP            : out std_logic_vector(15 downto 0);
        R1, R2        : out std_logic_vector(3 downto 0);
        Neg           : out std_logic;
        HEX0, HEX1    : out std_logic_vector(6 downto 0);
        HEX2, HEX3    : out std_logic_vector(6 downto 0);
        HEX4, HEX5    : out std_logic_vector(6 downto 0)
    );
end entity FPGA_Processor;

architecture structural of FPGA_Processor is
    signal A_reg, B_reg : std_logic_vector(7 downto 0);
    signal state_i, digit_i : std_logic_vector(3 downto 0);
    signal op_i : std_logic_vector(15 downto 0);

    signal lo1, hi1, lo2, hi2, lo3, hi3 : std_logic_vector(3 downto 0);
    signal neg1, neg2, neg3 : std_logic;
    signal even_code : std_logic_vector(3 downto 0);

    signal lo_sel, hi_sel : std_logic_vector(3 downto 0);
    signal neg_sel : std_logic;
    signal yn_display : std_logic_vector(6 downto 0);
begin
    U_L1: entity work.Latch1(rtl)
        port map (Clock => Clock, Resetn => Resetn, A => A, Q => A_reg);

    U_L2: entity work.Latch2(rtl)
        port map (Clock => Clock, Resetn => Resetn, B => B, Q => B_reg);

    U_FSM: entity work.FSM(rtl)
        port map (Clock => Clock, Resetn => Resetn, data_in => data_in,
                  current_state => state_i, student_id => digit_i);

    U_DEC: entity work.decod4x16(structural)
        port map (p => state_i, OP => op_i);

    U_A1: entity work.ALU_1(rtl)
        port map (A => A_reg, B => B_reg, OP => op_i,
                  R1 => lo1, R2 => hi1, Neg => neg1);

    U_A2: entity work.ALU_2(rtl)
        port map (A => A_reg, B => B_reg, OP => op_i,
                  R1 => lo2, R2 => hi2, Neg => neg2);

    U_A3: entity work.ALU_3(structural)
        port map (A => A_reg, B => B_reg, OP => op_i,
                  student_id => digit_i, R1 => lo3, R2 => hi3,
                  Neg => neg3, Result => even_code);

    lo_sel <= lo2 when ALU_Mode = "01" else
              lo3 when ALU_Mode = "10" else lo1;
    hi_sel <= hi2 when ALU_Mode = "01" else
              hi3 when ALU_Mode = "10" else hi1;
    neg_sel <= neg2 when ALU_Mode = "01" else
               neg3 when ALU_Mode = "10" else neg1;

    R1 <= lo_sel;
    R2 <= hi_sel;
    Neg <= neg_sel;
    OP <= op_i;
    student_id <= digit_i;
    current_state <= state_i;

    U_HEX0: entity work.sseg_hex(rtl) port map (bcd => lo_sel, HEX => HEX0);
    U_HEX1: entity work.sseg_hex(rtl) port map (bcd => hi_sel, HEX => HEX1);
    U_HEX2: entity work.sseg_hex(rtl) port map (bcd => digit_i, HEX => HEX2);
    U_HEX3: entity work.sseg_hex(rtl) port map (bcd => state_i, HEX => HEX3);
    U_YN: entity work.sseg_yesno(rtl)
        port map (Result => even_code, HEX => yn_display);
    HEX4 <= yn_display when ALU_Mode = "10" else "1111111";
    HEX5 <= "0111111" when neg_sel = '1' else "1111111";  -- '-' or blank
end architecture structural;
