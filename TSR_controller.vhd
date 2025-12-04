library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entity declaration for the TSR_controller
entity TSR_controller is
    Port (
        GResetN : in STD_LOGIC;       -- Active low reset signal
        TClock  : in STD_LOGIC;       -- Clock signal
        TSR_Busy : out STD_LOGIC;     -- Busy signal
        TSR_shift : out STD_LOGIC;    -- Shift signal
        TSR_load : out STD_LOGIC;     -- Load signal
        TSR_Done : out STD_LOGIC      -- Done signal
    );
end TSR_controller;

-- Architecture definition for the TSR_controller
architecture Structural of TSR_controller is

    -- Component declaration for enASdFF_2
    COMPONENT enASdFF_2 is
        port (
            i_resetBar : in STD_LOGIC;
            i_d        : in STD_LOGIC;
            i_enable   : in STD_LOGIC;
            i_clock    : in STD_LOGIC;
            o_q        : out STD_LOGIC;
            o_qBar     : out STD_LOGIC
        );
    end COMPONENT;

    -- Component declaration for enARdFF_2
    component enARdFF_2 is
        port (
            i_resetBar : in STD_LOGIC;
            i_d        : in STD_LOGIC;
            i_enable   : in STD_LOGIC;
            i_clock    : in STD_LOGIC;
            o_q        : out STD_LOGIC;
            o_qBar     : out STD_LOGIC
        );
    end component;

    -- Signal declarations
    signal signal_t : STD_LOGIC_VECTOR(11 downto 0);
    signal signal_timeout : STD_LOGIC;
    signal signal_timerout : STD_LOGIC_VECTOR(9 downto 0);

begin

    -- Instance of enASdFF_2 for the reset signal
    reset_t0: enASdFF_2
        PORT MAP(GResetN, '0', '1', TClock, signal_t(0));

    -- Generate statement to create multiple instances of enARdFF_2
    generateDFF: for i in 10 downto 1 generate
        DFFs: enARdFF_2
            port map (
                i_resetBar => GResetN,
                i_clock => TClock,
                i_d => signal_t(i-1),
                i_enable => '1',
                o_q => signal_t(i)
            );
    end generate;

    -- Additional instance of enARdFF_2 for the last bit
    DFFs: enARdFF_2
        port map (
            i_resetBar => GResetN,
            i_clock => TClock,
            i_d => signal_t(10) or signal_t(11),
            i_enable => '1',
            o_q => signal_t(11)
        );

    -- Output signal assignments
    TSR_load <= signal_t(1);
    TSR_shift <= signal_t(2) or signal_t(3) or signal_t(4) or signal_t(5) or signal_t(6) or
                signal_t(7) or signal_t(8) or signal_t(9) or signal_t(10) or signal_t(11);
    TSR_Busy <= signal_t(0) or signal_t(1) or signal_t(2) or signal_t(3) or signal_t(4) or
               signal_t(5) or signal_t(6) or signal_t(7) or signal_t(8) or signal_t(9) or signal_t(10);
    TSR_Done <= signal_t(11);

end Structural;
