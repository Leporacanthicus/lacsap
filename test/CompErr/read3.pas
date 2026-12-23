// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rd;

var
   f : text;
   v : ^integer;
begin
   read(f, v);
// CHECK: [[@LINE-1]]:14: Error: Argument for Read/ReadStr/ReadLN should not be a pointer
end.
// CHECK-NOT: Error:
