// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rd;

begin
   read;
// CHECK: [[@LINE-1]]:9: Error: Read must have arguments
end.
// CHECK-NOT: Error:
