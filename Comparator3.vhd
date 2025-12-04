library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparator3 is
    Port (
        count : in STD_LOGIC_VECTOR(2 downto 0);
        match : out STD_LOGIC
    );
end Comparator3;

architecture Structural of Comparator3 is

    signal not_count : STD_LOGIC_VECTOR(2 downto 0);
    signal and_gate : STD_LOGIC;

begin

    -- Invert count
    not_count <= not count;

    -- AND gate to check if all bits of count are zero
    and_gate <= not_count(0) and not_count(1) and not_count(2);

    -- Match output is equal to and_gate
    match <= and_gate;

end Structural;
