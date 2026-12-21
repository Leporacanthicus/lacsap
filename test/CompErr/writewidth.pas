// RUN: not %lacsap %s 2>&1 | FileCheck %s
program bad;

var
   r : real;
   i : integer;

begin
   r := 4.2;
   i := 19;
   writeln("r=", r:5:3.0, " i=", i:5.2);
//CHECK: [[@LINE-1]]:20: Error: Precision field should be integer
//CHECK: [[@LINE-2]]:36: Error: Width field should be an integer
end.
