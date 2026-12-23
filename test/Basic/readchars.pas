// RUN: %lacsap %s && ./%{s:stem} < ./%{s:stem}.in | FileCheck %s
program p;

var
   a : array [1..100] of char;

begin
   read(a);
   writeln(a);
end. 
// CHECK: Abcdef hello, world
