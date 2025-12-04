library ieee;
use ieee.std_logic_1164.all;

entity MUX4x1 is
    port(
        INPUT: in std_logic_vector(3 downto 0);
        OUTPUT: out std_logic;
        C: in std_logic_vector(1 downto 0)
    );
end;

architecture Structural of MUX4x1 is
	signal sel: std_logic_vector(3 downto 0); -- Decoder outputs
begin

	    -- Decoder logic to determine which input to select
    sel(0) <= not C(1) and not C(0);  -- C = "00"
    sel(1) <= not C(1) and C(0);      -- C = "01"
    sel(2) <= C(1) and not C(0);      -- C = "10"
    sel(3) <= C(1) and C(0);          -- C = "11"
	 
	 
    OUTPUT <=
        (INPUT(3) and sel(3)) or
        (INPUT(2) and sel(2)) or
        (INPUT(1) and sel(1)) or
        (INPUT(0) and sel(0));
end;
