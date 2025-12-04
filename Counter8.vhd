LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY Counter8 IS
    PORT(
        RESETN, EN : IN  STD_LOGIC;
        CLK            : IN  STD_LOGIC;
        COUNT            : OUT STD_LOGIC_VECTOR(7 downto 0)
    );
END Counter8;

ARCHITECTURE rtl OF Counter8 IS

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
    -- Internal signals
    --------------------------------------------------------------------
    SIGNAL q      : STD_LOGIC_VECTOR(7 downto 0);
    SIGNAL qBar   : STD_LOGIC_VECTOR(7 downto 0);
    SIGNAL nextQ  : STD_LOGIC_VECTOR(7 downto 0);
    SIGNAL carry  : STD_LOGIC_VECTOR(7 downto 0);

BEGIN

    --------------------------------------------------------------------
    -- Carry chain for binary incrementer
    -- carry(i) = AND of bits q(0..i)
    --------------------------------------------------------------------
    carry(0) <= q(0);

    genCarry: FOR i IN 1 TO 7 GENERATE
        carry(i) <= carry(i-1) AND q(i);
    END GENERATE;

    --------------------------------------------------------------------
    -- Next-state logic
    --------------------------------------------------------------------
    nextQ(0) <= NOT q(0);                 -- LSB toggles

    genNext: FOR i IN 1 TO 7 GENERATE
        nextQ(i) <= q(i) XOR carry(i-1);  -- XOR with carry from lower bits
    END GENERATE;

    --------------------------------------------------------------------
    -- Instantiate 8 flip-flops
    --------------------------------------------------------------------
    genFF: FOR i IN 0 TO 7 GENERATE
        ff_i: enARdFF_2
            PORT MAP(
                i_resetBar => RESETN,
                i_d        => nextQ(i),
                i_enable   => EN,
                i_clock    => CLK,
                o_q        => q(i),
                o_qBar     => qBar(i)
            );
    END GENERATE;

    --------------------------------------------------------------------
    -- Output
    --------------------------------------------------------------------
    COUNT <= q;

END rtl;
