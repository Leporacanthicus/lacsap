// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

type
   e = (Red, Blue, Green);
   r = real;
   t = record
	  case e of
	  Red : (x: integer);
	    Blue : (y: real);
	    r	 : (z: char);
// CHECK: [[@LINE-1]]:1: Error: Invalid constant, expected identifier for enumerated type
// CHECK-NOT: Error:
	  end;
       end;

begin
end.
