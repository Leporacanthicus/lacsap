// RUN: not %lacsap %s 2>&1 | FileCheck %s
program g;

procedure p;

label 1;

   procedure pp;

   begin
      1:
// CHECK: [[@LINE-1]]:8: Error: Can't use label in a different scope than the declaration
// CHECK-NOT: Error:
   end;
	
   
begin
end; { p }


begin
     p;
end.
