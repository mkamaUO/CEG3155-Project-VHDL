library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparator8 is
    Port (
        count : in STD_LOGIC_VECTOR(7 downto 0);
        match : out STD_LOGIC_VECTOR(7 downto 0)
    );
end;

architecture Structural of Comparator8 is
    signal n : STD_LOGIC_VECTOR(7 downto 0);
begin
    -- Invert all count bits
    gen_not: for i in 0 to 7 generate
        n(i) <= not count(i);
    end generate;

    -- Define each match output (one-hot)
    match(0) <= n(7) and n(6) and n(5) and n(4) and n(3) and n(2) and n(1) and n(0);
    match(1) <= n(7) and n(6) and n(5) and n(4) and n(3) and n(2) and n(0) and count(1);
    match(2) <= n(7) and n(6) and n(5) and n(4) and n(3) and n(1) and n(0) and count(2);
    match(3) <= n(7) and n(6) and n(5) and n(4) and n(3) and n(1) and count(0) and count(2);
    match(4) <= n(7) and n(6) and n(5) and n(4) and n(2) and n(1) and n(0) and count(3);
    match(5) <= n(7) and n(6) and n(5) and n(4) and n(2) and n(1) and count(0) and count(3);
    match(6) <= n(7) and n(6) and n(5) and n(4) and n(2) and count(1) and n(0) and count(3);
    match(7) <= n(7) and n(6) and n(5) and n(4) and n(2) and count(1) and count(0) and count(3);
    -- Continue pattern for all 8 outputs based on one-hot encoding
end Structural;
