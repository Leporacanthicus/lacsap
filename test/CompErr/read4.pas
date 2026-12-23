// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rd;

begin
   read(3);
// CHECK: [[@LINE-1]]:10: Error: Invalid argument for Read/ReadLN/ReadStr - must be a variable-expression
end.
// CHECK-NOT: Error:
