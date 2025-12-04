library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparator6 is
    Port (
        count : in STD_LOGIC_VECTOR(5 downto 0);
        match : out STD_LOGIC
    );
end Comparator6;

architecture Structural of Comparator6 is

    signal not_count : STD_LOGIC_VECTOR(5 downto 0);
    signal and_gate : STD_LOGIC;

begin

    -- Invert count
    not_count <= not count;

    -- AND gate to check if all bits of count are zero
    and_gate <= not_count(0) and not_count(1) and not_count(2) and 
                not_count(3) and not_count(4) and not_count(5);

    -- Match output is equal to and_gate
    match <= and_gate;

end Structural;
