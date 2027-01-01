// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   e = (Red, Green, Blue);
   a = record
	  case integer of 
	    1 : (x: integer);
// CHECK: [[@LINE-1]]:7: Error: Value already used: 1 in variant declaration
// CHECK-NOT: Error:
	    1 : (y: real);
	   end;

begin
end.
