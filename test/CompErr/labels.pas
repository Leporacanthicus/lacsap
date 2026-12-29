// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ll;

label
   1, 2, 1;
// CHECK: [[@LINE-1]]:5: Error: Multiple label definition: '1'
// CHECK-NOT: Error:
begin
end.
