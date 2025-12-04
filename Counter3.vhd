LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY Counter3 IS
    PORT(
        RESETN, EN : IN  STD_LOGIC;
        CLK            : IN  STD_LOGIC;
        COUNT            : OUT STD_LOGIC_VECTOR(2 downto 0)
    );
END Counter3;

ARCHITECTURE rtl OF Counter3 IS

    COMPONENT enARdFF_2
        PORT(
            i_resetBar : IN  STD_LOGIC;
            i_d        : IN  STD_LOGIC;
            i_enable   : IN  STD_LOGIC;
            i_clock    : IN  STD_LOGIC;
            o_q, o_qBar: OUT STD_LOGIC
        );
    END COMPONENT;

    --------------------------------------------------------------------
    -- Internal signals for flip-flop outputs and complements
    --------------------------------------------------------------------
    SIGNAL q     : STD_LOGIC_VECTOR(2 downto 0);
    SIGNAL qBar  : STD_LOGIC_VECTOR(2 downto 0);
    SIGNAL nextQ : STD_LOGIC_VECTOR(2 downto 0);

BEGIN

    --------------------------------------------------------------------
    -- Next-state logic for 3-bit binary Counter3
    --------------------------------------------------------------------
    nextQ(0) <= NOT q(0);                         -- bit0 toggles
    nextQ(1) <= q(1) XOR q(0);                    -- bit1 toggles on carry from bit0
    nextQ(2) <= q(2) XOR (q(1) AND q(0));         -- bit2 toggles on carry from bit1&0

    --------------------------------------------------------------------
    -- Generate FF instances for bits 0..2
    --------------------------------------------------------------------
    genFF: FOR i IN 0 TO 2 GENERATE
        ff_i: enARdFF_2
            PORT MAP(
                i_resetBar => RESETN,
                i_d        => nextQ(i),
                i_enable   => EN,
                i_clock    => CLK,
                o_q        => q(i),
                o_qBar     => qBar(i)
            );
    END GENERATE genFF;

    --------------------------------------------------------------------
    -- Output
    --------------------------------------------------------------------
    COUNT <= q;

END rtl;
