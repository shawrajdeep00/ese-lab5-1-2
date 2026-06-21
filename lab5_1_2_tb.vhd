library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab5_1_2_tb is
end lab5_1_2_tb;

architecture Behavioral of lab5_1_2_tb is
    signal S      : STD_LOGIC := '0';
    signal R      : STD_LOGIC := '0';
    signal Enable : STD_LOGIC := '0';
    signal Q      : STD_LOGIC;
    signal Qbar   : STD_LOGIC;
begin
    uut: entity work.lab5_1_2
        port map (
            S      => S,
            R      => R,
            Enable => Enable,
            Q      => Q,
            Qbar   => Qbar
        );

    stim_proc: process
    begin
        S <= '0'; R <= '0'; Enable <= '0';
        wait for 20 ns;

        Enable <= '1';
        S <= '1'; R <= '0';
        wait for 20 ns;

        S <= '0'; R <= '0';
        wait for 20 ns;

        Enable <= '0';
        S <= '0'; R <= '1';
        wait for 20 ns;

        Enable <= '1';
        wait for 20 ns;

        S <= '0'; R <= '0';
        wait for 20 ns;

        S <= '1'; R <= '1';
        wait for 20 ns;

        S <= '0'; R <= '0';
        wait for 20 ns;

        wait;
    end process;
end Behavioral;
