// RUN: not %lacsap %s 2>&1 | FileCheck %s
program badwrite;

var
   f : text;
   v : ^integer;
begin
   write(f, v);
// CHECK: [[@LINE-1]]:15: Error: Argument for Write/WriteStr/WriteLN should not be a pointer
end.
// CHECK-NOT: Error:
