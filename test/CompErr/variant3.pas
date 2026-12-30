// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

type
   e = (Red, Blue, Green);
   r = real;
   t = record
	  case e of
	  Red : (x: integer);
	    Blue : (y: real);
	    2.7	 : (z: char);
// CHECK: [[@LINE-1]]:7: Error: Invalid constant value, expected char, integer or enum value
// CHECK-NOT: Error:
	  end;
       end;

begin
end.
