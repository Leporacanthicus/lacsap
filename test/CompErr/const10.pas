// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = 12 / 'c';
// CHECK: [[@LINE-1]]:17: Error: Expected numeric values for '/' operation
// CHECK-NOT: Error:
begin
end.
