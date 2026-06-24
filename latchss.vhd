----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.10.2025 22:28:38
-- Design Name: 
-- Module Name: latchss - Behavioral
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

entity latchss is
    Port ( d : in STD_LOGIC;
           h : in STD_LOGIC;
           set : in STD_LOGIC;
           reset : in STD_LOGIC;
           q : out STD_LOGIC;
           qb : out STD_LOGIC);
end latchss;

architecture Behavioral of latchss is
signal qtemp : std_logic ; 

begin
process 
begin 
wait until h='1' ;
if set='1' then qtemp<='1' ;
elsif reset='1' then qtemp<='0';
else qtemp<=d; 
end if ;
end process; 
q<=qtemp;
qb<=not(qtemp); 
end Behavioral;
