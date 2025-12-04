-- Library declaration
library IEEE;

-- Use the standard logic library
use IEEE.STD_LOGIC_1164.ALL;

-- Entity declaration for the BRG (Bit Rate Generator)
entity BRG is
    Port (
        clk_in    : in  STD_LOGIC;          -- Input clock signal
        resetN    : in  STD_LOGIC;          -- Active low reset signal
        enable    : in  STD_LOGIC;          -- Enable signal
        sel       : in  STD_LOGIC_VECTOR(2 downto 0); -- Selection signal for the multiplexer
        bclkx8    : out STD_LOGIC;          -- Output clock signal (8 times the input clock)
        bclk      : out STD_LOGIC           -- Output clock signal
    );
end BRG;

-- Architecture declaration for the BRG
architecture Structural of BRG is

    -- Component declarations for the counters
    component Counter3 is
        Port (
            CLK    : in  STD_LOGIC;
            RESETN : in  STD_LOGIC;
            EN     : in  STD_LOGIC;
            COUNT  : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;

    component Counter6 is
        Port (
            CLK    : in  STD_LOGIC;
            RESETN : in  STD_LOGIC;
            EN     : in  STD_LOGIC;
            COUNT  : out STD_LOGIC_VECTOR(5 downto 0)
        );
    end component;

    component Counter8 is
        Port (
            CLK    : in  STD_LOGIC;
            RESETN : in  STD_LOGIC;
            EN     : in  STD_LOGIC;
            COUNT  : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    -- Component declarations for the comparators
    component Comparator3 is
        Port (
            count  : in  STD_LOGIC_VECTOR(2 downto 0);
            match  : out STD_LOGIC
        );
    end component;

    component Comparator6 is
        Port (
            count  : in  STD_LOGIC_VECTOR(5 downto 0);
            match  : out STD_LOGIC
        );
    end component;

    component Comparator8 is
        Port (
            count  : in  STD_LOGIC_VECTOR(7 downto 0);
            match  : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    -- Component declaration for the multiplexer
    component mux8b3s is
        Port (
            INPUT  : in  STD_LOGIC_VECTOR(7 downto 0);
            S      : in  STD_LOGIC_VECTOR(2 downto 0);
            OUTPUT : out STD_LOGIC
        );
    end component;

    -- Signal declarations
    signal counter_out_3    : STD_LOGIC_VECTOR(2 downto 0);
    signal comparator_out_3 : STD_LOGIC;
    signal counter_out_6    : STD_LOGIC_VECTOR(5 downto 0);
    signal comparator_out_6 : STD_LOGIC;
    signal counter_out_8    : STD_LOGIC_VECTOR(7 downto 0);
    signal comparator_out_8 : STD_LOGIC_VECTOR(7 downto 0);
    signal muxout           : STD_LOGIC;

begin

    -- Instantiate the 3-bit counter
    c0: Counter3 port map(
        CLK    => muxout,
        RESETN => resetN,
        EN     => enable,
        COUNT  => counter_out_3
    );

    -- Instantiate the 6-bit counter
    c1: Counter6 port map(
        CLK    => clk_in,
        RESETN => resetN,
        EN     => enable,
        COUNT  => counter_out_6
    );

    -- Instantiate the 3-bit comparator
    comp0: Comparator3 port map(
        count  => counter_out_3,
        match  => comparator_out_3
    );

    -- Instantiate the 6-bit comparator
    comp1: Comparator6 port map(
        count  => counter_out_6,
        match  => comparator_out_6
    );

    -- Instantiate the 8-bit counter
    c2: Counter8 port map(
        CLK    => comparator_out_6,
        RESETN => resetN,
        EN     => enable,
        COUNT  => counter_out_8
    );

    -- Instantiate the 8-bit comparator
    comp2: Comparator8 port map(
        count  => counter_out_8,
        match  => comparator_out_8
	 );

	 mux: mux8b3s port map(
		 INPUT=> comparator_out_8,
		 S=> sel,
		 OUTPUT => muxout
	 );

bclkx8 <= muxout;
bclk <= comparator_out_3;

end Structural;