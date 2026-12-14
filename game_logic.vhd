library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity game_logic is
    port(
        clk        : in STD_LOGIC;
        rst        : in STD_LOGIC;
        drop_btn   : in STD_LOGIC;
        pot        : in unsigned(11 downto 0);
        x          : in unsigned(9 downto 0);
        y          : in unsigned(9 downto 0);
  
        paddle_x   : out STD_LOGIC_VECTOR(7 downto 0);
        ball_x     : out STD_LOGIC_VECTOR(7 downto 0);
        ball_y     : out STD_LOGIC_VECTOR(7 downto 0);
        ball_on    : out STD_LOGIC;
        lives      : out integer range 0 to 5;
    );
end game_logic;

architecture behavioral of game_logic is

-- game state
process(clk)

begin
    if rising_edge(clk) then
        if drop_btn then -- if user requests new ball
            drop_req <= '1';
        end if;

        if rst = '0'

    end if;
end process;
-- outputs
bricks   <= grid;
paddle_x <= paddle_x;
ball_x   <= ball_X;
ball_y   <= ball_y;
ball_on  <= ball_on;

end behavioral;