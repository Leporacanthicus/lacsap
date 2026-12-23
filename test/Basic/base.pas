// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program base;

var
   x : integer;

begin
   x := 11#a;
   writeln(x);
   x := 12#b;
   writeln(x);
   x := 17#gg;
   writeln(x);
   x := 36#100;
   writeln(x);
   x := 16#100;
   writeln(x);
   x := 16#100000;
   writeln(x);
   x := 16#ffffffff;
   writeln(x);
   x := 2#100;
   writeln(x);
   x := 2#10000000000000000000000000000000;
   writeln(x);
   writeln(16#fffffffff);
end.
// CHECK: 10
// CHECK: 11
// CHECK: 288
// CHECK: 1296
// CHECK: 256
// CHECK: 1048576
// CHECK: -1
// CHECK: 4
// CHECK: -2147483648
// CHECK: 68719476735
