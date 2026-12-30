// RUN: not %lacsap %s 2>&1 | FileCheck %s
program g;

procedure p;

label 1;
   
begin
end; { p }


begin
   1:
// CHECK: [[@LINE-1]]:5: Error: Label '1' not declared
// CHECK-NOT: Error:
     p;
end.
