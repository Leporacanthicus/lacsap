// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = not 'c';
// CHECK: [[@LINE-1]]:13: Error: Unary operation not allowed for char constants
// CHECK-NOT: Error:
begin
end.
