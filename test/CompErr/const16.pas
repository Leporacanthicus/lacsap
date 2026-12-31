// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   b = +false;
// CHECK: [[@LINE-1]]:10: Error: Unary + or - not allowed for bool constants
// CHECK-NOT: Error:
begin
end.
