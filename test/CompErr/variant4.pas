// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

type
   e = (Red, Blue, Green);
   t = record
	  case integer of
	    1 : (x: integer);
	    2, 'c' : (y: real);
// CHECK: [[@LINE-1]]:10: Error: Expected token to match type
// CHECK-NOT: Error:
	  end;
       end;

begin
end.
