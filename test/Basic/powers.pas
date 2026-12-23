// RUN: %lacsap %s -mcmodel=medium && ./%{s:stem} | FileCheck %s
program p;

const
   maxvalue = 2300 * 1000 * 1000;
   limit    = trunc(sqrt(maxvalue)+1);
   
var
   i   : integer;
   j   : longint;
   n   : longint;
   all : array [1..maxvalue] of boolean;

begin
   writeln('Looking for pairs of powers that are 1 apart up to ', maxvalue);
   
   for i := 2 to limit do begin
      n := i;
      n := n * i;
      while n < maxvalue do begin
	 all[n] := true;
	 n := n * i; 
     end;
   end;

   for j := 1 to maxvalue-1 do begin 
      if all[j] and all[j+1] then
	 writeln(j, ' ', j+1);
   end;
end.
// CHECK: Looking for pairs of powers that are 1 apart up to 2300000000
// CHECK: 8 9
