// RUN: not %lacsap %s 2>&1 | FileCheck %s
program badwrite;

begin
   write;
// CHECK: [[@LINE-1]]:10: Error: Write or WriteStr must have arguments
end.
// CHECK-NOT: Error:
