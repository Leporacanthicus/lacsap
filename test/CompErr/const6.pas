// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = integer[1928];
   c = integer[42];
// CHECK: [[@LINE-1]]:6: Error: Name 'c' is already declared as a constant
// CHECK-NOT: Error:
begin
   writeln(c);
end.
