library ieee;
use ieee.std_logic_1164.all;

-- Entity declaration for TransmitterController
entity TransmitterController is
    port (
        GResetN : in std_logic;       -- Active low reset signal
        CLK     : in std_logic;       -- Clock signal
        Done    : in std_logic;       -- Done signal
        S1      : out std_logic;      -- Output signal S1
        S0      : out std_logic       -- Output signal S0
    );
end TransmitterController;

-- Architecture declaration for TransmitterController
architecture Structural of TransmitterController is

    -- Component declaration for enARdFF_2 flip-flop
    component enARdFF_2 is
        port (
            i_resetBar : in std_logic;  -- Active low reset signal
            i_d        : in std_logic;  -- Data input
            i_enable   : in std_logic;  -- Enable signal
            i_clock    : in std_logic;  -- Clock signal
            o_q        : out std_logic  -- Data output
        );
    end component;

    -- Signals for internal wiring
    signal s0_next, s1_next : std_logic;
    signal s0_i, s1_i       : std_logic;

begin

    -- Logic Gates for Increment Logic

    -- AND Gate for Enable and S0
    s0_next <= ((not s0_i) and Done) or (s0_i and not Done);

    -- XOR Gate for S1
    s1_next <= (s1_i xor (s0_i and Done)) or (s1_i and not(s0_i and Done));

    -- Flip-Flops for S0 and S1

    -- Flip-Flop for S0
    SO_FF: enARdFF_2
        port map (
            i_resetBar => GResetN,
            i_d        => s0_next,
            i_enable   => Done,
            i_clock    => CLK,
            o_q        => s0_i
        );

    -- Flip-Flop for S1
    S1_FF: enARdFF_2
        port map (
            i_resetBar => GResetN,
            i_d        => s1_next,
            i_enable   => Done,
            i_clock    => CLK,
            o_q        => s1_i
        );

    -- Output Assignment
    S0 <= s0_i;
    S1 <= s1_i;

end Structural;
