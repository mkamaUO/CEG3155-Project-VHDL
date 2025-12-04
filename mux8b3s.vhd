library ieee;
use ieee.std_logic_1164.all;

entity mux8b3s is
    port(
        INPUT : in std_logic_vector(7 downto 0);
        OUTPUT : out std_logic;
        S : in std_logic_vector(2 downto 0)
    );
end;


architecture Structural of mux8b3s is

    -- Component declaration for your 4x1 mux
    component MUX4x1
        port(
            INPUT : in std_logic_vector(3 downto 0);
            OUTPUT : out std_logic;
            C : in std_logic_vector(1 downto 0)
        );
    end component;

    signal Y0, Y1 : std_logic;  -- Outputs of the two 4×1 muxes

begin

    -- Lower 4×1 mux (inputs 3..0)
    M0: MUX4x1 port map(
        INPUT  => INPUT(3 downto 0),
        OUTPUT => Y0,
        C      => S(1 downto 0)
    );

    -- Upper 4×1 mux (inputs 7..4)
    M1: MUX4x1 port map(
        INPUT  => INPUT(7 downto 4),
        OUTPUT => Y1,
        C      => S(1 downto 0)
    );

    -- Final 2×1 selection using S(2)
    OUTPUT <= (Y0 and not S(2)) or
              (Y1 and S(2));

end Structural;
