// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program p;

var 
   a : string[20];
   n : integer;
begin
   a := 'abcdefghij';

   for n := 1 to 10 do
      writeln(a[1..n]);

end.
// CHECK: a
// CHECK: ab
// CHECK: abc
// CHECK: abcd
// CHECK: abcde
// CHECK: abcdef
// CHECK: abcdefg
// CHECK: abcdefgh
// CHECK: abcdefghi
// CHECK: abcdefghij



