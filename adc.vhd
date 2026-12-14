library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity adc is
    port(
        clk    : in STD_LOGIC;
        rst    : in STD_LOGIC;
        data   : out STD_LOGIC_VECTOR(11 downto 0)
    );
end adc;

architecture behavioral of adc is

    signal adc_pll_clock_clk      : STD_LOGIC;
    signal locked                 : STD_LOGIC;
    signal response_valid         : STD_LOGIC;
    signal response_data          : STD_LOGIC_VECTOR(11 downto 0);
    signal response_channel       : STD_LOGIC_VECTOR(4 downto 0);
    signal command_valid          : STD_LOGIC;
    signal command_channel        : STD_LOGIC_VECTOR(4 downto 0);
    signal command_startofpacket  : STD_LOGIC;
    signal command_endofpacket    : STD_LOGIC;
    signal command_ready          : STD_LOGIC;
    signal response_startofpacket : STD_LOGIC;
    signal response_endofpacket   : STD_LOGIC;
    signal latest                 : STD_LOGIC_VECTOR(11 downto 0);

    signal counter : integer := 0;

    component adc_pll is
        port (
            areset : IN  STD_LOGIC := '0';
            inclk0 : IN  STD_LOGIC := '0';
            c0     : OUT STD_LOGIC;
            c1     : OUT STD_LOGIC;
            locked : OUT STD_LOGIC
        );
    end component;

	component pot_adc is
		port (
			clock_clk              : in  std_logic                     := 'X';             -- clk
			reset_sink_reset_n     : in  std_logic                     := 'X';             -- reset_n
			adc_pll_clock_clk      : in  std_logic                     := 'X';             -- clk
			adc_pll_locked_export  : in  std_logic                     := 'X';             -- export
			command_valid          : in  std_logic                     := 'X';             -- valid
			command_channel        : in  std_logic_vector(4 downto 0)  := (others => 'X'); -- channel
			command_startofpacket  : in  std_logic                     := 'X';             -- startofpacket
			command_endofpacket    : in  std_logic                     := 'X';             -- endofpacket
			command_ready          : out std_logic;                                        -- ready
			response_valid         : out std_logic;                                        -- valid
			response_channel       : out std_logic_vector(4 downto 0);                     -- channel
			response_data          : out std_logic_vector(11 downto 0);                    -- data
			response_startofpacket : out std_logic;                                        -- startofpacket
			response_endofpacket   : out std_logic                                         -- endofpacket
		);
	end component pot_adc;

  
begin

    PLL1 : adc_pll
        port map(
            areset => not rst,
            inclk0 => clk,
            c0     => adc_pll_clock_clk,
            c1     => clk_125kHz,
            locked => locked
        );
    
    u0 : pot_adc
		port map (
			clock_clk              => clk,                                  --          clock.clk
			reset_sink_reset_n     => rst,                                  --     reset_sink.reset_n
			adc_pll_clock_clk      => adc_pll_clock_clk,                    --  adc_pll_clock.clk
			adc_pll_locked_export  => locked,                               -- adc_pll_locked.export
			command_valid          => '1',                        --        command.valid
			command_channel        => "00001",                      --               .channel
			command_startofpacket  => '1',                --               .startofpacket
			command_endofpacket    => '1',                  --               .endofpacket
			command_ready          => open,                        --               .ready
			response_valid         => response_valid,                       --       response.valid
			response_channel       => open,                     --               .channel
			response_data          => response_data,                                 --               .data
			response_startofpacket => open,               --               .startofpacket
			response_endofpacket   => open                  --               .endofpacket
		);
        
    process (clk) begin
        if rising_edge(clk) then
            if rst = '0' then
                data <= response_data;
            end if;
        end if;
    end process;
 
end behavioral;