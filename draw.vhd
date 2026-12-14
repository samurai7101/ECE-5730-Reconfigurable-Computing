library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.game_pkg.ALL;

entity draw is
    port(
        visible : in STD_LOGIC;
        x : in UNSIGNED(9 downto 0);
        y : in UNSIGNED(9 downto 0);

        paddle_x : in STD_LOGIC;

        ball_x : in UNSIGNED(9 downto 0);
        ball_y : in UNSIGNED(9 downto 0);

        bricks : in grid_t;

        color : out STD_LOGIC_VECTOR(11 downto 0)
    );
end draw;

architecture behavioral of draw is
begin
  
end behavioral;



 