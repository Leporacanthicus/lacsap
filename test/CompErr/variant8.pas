// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   e = (Red, Green, Blue);
   a = record
	  case e of 
	    1 : (x: integer);
// CHECK: [[@LINE-1]]:10: Error: Marker type does not match member variant type
// CHECK-NOT: Error:
	    Red : (y: real);
	   end;
	end;
begin
end.
