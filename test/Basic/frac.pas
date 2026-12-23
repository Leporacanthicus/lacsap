// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program fr;

var
   r :  real;

begin
   r := 7.125;
   writeln(frac(r):5:3);
end.
// CHECK: 0.125
