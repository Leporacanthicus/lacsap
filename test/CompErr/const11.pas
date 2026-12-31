// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = [1, 2, 3, 'a'];
// CHECK: [[@LINE-1]]:23: Error: Not all elements of set are same type
// CHECK-NOT: Error:
begin
end.
