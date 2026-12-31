// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   b = false;
   c = -b;
// CHECK: [[@LINE-1]]:10: Error: Can't negate 'b' only integer and real types can be negated
// CHECK-NOT: Error:
begin
end.
