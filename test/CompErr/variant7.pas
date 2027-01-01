// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   a =  record
	   case real of
// CHECK: [[@LINE-1]]:15: Error: Expect variant selector to be integral type
// CHECK-NOT: Error:
	     1 : (x: integer);
	     2 : (y: real);
	   end;
	end;
begin
end.
