library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.std_logic_arith.all; 
use IEEE.std_logic_unsigned.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity compteur is
    Port ( h : in STD_LOGIC;
           reset : in STD_LOGIC;
           q : out STD_LOGIC_VECTOR (7 downto 0));
end compteur;

architecture Behavioral of compteur is
signal qtemp : STD_LOGIC_VECTOR (7 downto 0);
begin
    process(h,reset)
    begin
        if reset='1' then qtemp<="00000000";
        elsif h'event and h='1' then 
          if qtemp<"11111111" then qtemp<=qtemp+1; 
          else qtemp<=qtemp-1; 
          end if ; 
       end if ; 
    end process;
    q<=qtemp;
end Behavioral;