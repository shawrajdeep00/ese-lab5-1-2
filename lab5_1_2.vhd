library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab5_1_2 is
    Port (
        S      : in  STD_LOGIC;
        R      : in  STD_LOGIC;
        Enable : in  STD_LOGIC;
        Q      : out STD_LOGIC;
        Qbar   : out STD_LOGIC
    );
end lab5_1_2;

architecture Dataflow of lab5_1_2 is
    signal Q_i    : STD_LOGIC;
    signal Qbar_i : STD_LOGIC;
begin
    Q_i    <= Qbar_i nor (R and Enable) after 2 ns;
    Qbar_i <= Q_i nor (S and Enable) after 2 ns;

    Q    <= Q_i;
    Qbar <= Qbar_i;
end Dataflow;
