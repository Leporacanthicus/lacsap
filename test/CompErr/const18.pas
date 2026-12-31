// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

var
   c :  (red, green, blue);

const
   b = integer(c);
// CHECK: [[@LINE-1]]:17: Error: Unexpected constant content
// CHECK-NOT: Error:
begin
end.
