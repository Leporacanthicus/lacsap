// RUN: not %lacsap %s 2>&1 | FileCheck %s
program t;

begin
   writeln('c' mod '1');
// CHECK: [[@LINE-1]]:16: Error: Types for DIV and MOD should be integer
   writeln(1.2 mod 1);
// CHECK: [[@LINE-1]]:16: Error: Types for DIV and MOD should be integer
   writeln('c' div '1');
// CHECK: [[@LINE-1]]:16: Error: Types for DIV and MOD should be integer
   writeln(1 div 1.3);
// CHECK: [[@LINE-1]]:14: Error: Types for DIV and MOD should be integer
   writeln(trunc(1.2) mod 1);
// CHECK-NOT: Error:
   writeln(trunc(1.2) div 1);
end.
