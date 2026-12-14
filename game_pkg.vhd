library IEEE;
use IEE.STD_LOGIC_1164.ALL;

package game_pkg is

    -- screen
    constant SCREEN_W   : integer := 640;
    constant SCREEN_H   : integer := 480;

    -- ball and paddle
    constant BALL_SIZE  : integer := 10;
    constant PADDLE_W   : integer := 40;
    constant PADDLE_TOP : integer := 475;

    -- bricks
    constant NUM_ROWS   : integer := 30;
    constant NUM_COLS   : integer := 40;
    constant NUM_BRICKS : integer := NUM_ROWS * NUM_COLS;

    -- brick grid and '1' = brick is present
    type grid_t is array (0 to NUM_ROWS - 1) of std_logic_vector(0 to NUM_COLS - 1);

end package game_pkg;