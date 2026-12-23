// RUN: not %lacsap %s 2>&1 | FileCheck %s
program wr;

var
   f :  text;

begin
   write(f);
// CHECK: [[@LINE-1]]:10: Error: Write must have arguments
end.
// CHECK-NOT: Error:
