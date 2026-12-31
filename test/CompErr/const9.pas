// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = 12 mod 45.3;
// CHECK: [[@LINE-1]]:20: Error: Expected integer constants for 'mod' operation
// CHECK-NOT: Error:
begin
end.
