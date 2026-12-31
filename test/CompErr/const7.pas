// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = 12 div 3.7;
// CHECK: [[@LINE-1]]:19: Error: Expected integer constants for 'div' operation
// CHECK-NOT: Error:
begin
end.
