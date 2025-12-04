library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity AddressDecoder is
	port( 
		sel: in STD_LOGIC_VECTOR (3 downto 0);
		o: out STD_LOGIC_VECTOR (7 downto 0)
	);
end;

architecture Structural of AddressDecoder is

signal M : std_logic_vector(7 downto 0) := "01001101";
signal S : std_logic_vector(7 downto 0) := "01010011";
signal r : std_logic_vector(7 downto 0) := "01110010";
signal y : std_logic_vector(7 downto 0) := "01111001";
signal g : std_logic_vector(7 downto 0) := "01100111";

component MUX8b4to1
	port( 
		I0 : in STD_LOGIC_VECTOR (7 downto 0);
		I1 : in STD_LOGIC_VECTOR (7 downto 0);
		I2 : in STD_LOGIC_VECTOR (7 downto 0);
		I3 : in STD_LOGIC_VECTOR (7 downto 0);
		C : in STD_LOGIC_VECTOR (1 downto 0);
		O : out STD_LOGIC_VECTOR (7 downto 0)
	);

end component;

signal mux_outputs1, mux_outputs2, mux_outputs3, mux_outputs4 : STD_LOGIC_VECTOR (7 downto 0);
signal or_output : STD_LOGIC_VECTOR (7 downto 0);

begin

M1: MUX8b4to1 
	port map(M, g, S, r, sel(1 downto 0), mux_outputs1);

M2: MUX8b4to1 
	port map(M, y, S, r, sel(1 downto 0), mux_outputs2);

M3: MUX8b4to1 
	port map(M, r, S, g, sel(1 downto 0), mux_outputs3);

M4: MUX8b4to1 
	port map(M, r, S, y, sel(1 downto 0), mux_outputs4);

Mo: MUX8b4to1 
	port map(mux_outputs1, mux_outputs2, mux_outputs3, mux_outputs4, sel(3 downto 2), o);

end;