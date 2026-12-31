// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = 12 pow 3.7;
// CHECK: [[@LINE-1]]:19: Error: Expected integer exponent for 'pow' operation
// CHECK-NOT: Error:
begin
end.
