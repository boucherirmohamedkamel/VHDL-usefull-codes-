----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.10.2025 18:19:57
-- Design Name: 
-- Module Name: reguniv - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity reguniv is
    Port ( e : in STD_LOGIC_VECTOR (3 downto 0);
           h : in STD_LOGIC;
           com : in STD_LOGIC_VECTOR (1 downto 0);
           s : out STD_LOGIC_VECTOR (3 downto 0));
end reguniv;

architecture Behavioral of reguniv is

signal stemp : std_logic_vector(3 downto 0) ; 

begin
process (h,com)
begin 
if h'event and h='1' then  
case com is
         when "00" => stemp<=e;
         when "01" => stemp<='0'&e(3 downto 1) ; 
         when "10" => stemp<=e(2 downto 0)&'0'; 
         when others =>stemp<=stemp;
 end case ; 
 end if ; 
 end process; 
s<=stemp; 
 
end Behavioral;
