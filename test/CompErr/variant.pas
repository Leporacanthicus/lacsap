// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

type
   e = (Red, Blue, Green);
   t = record
	  case e of
	    Red	 : (x: integer);
	    Blue : (y: real);
	    2	 : (z: char);
// CHECK: [[@LINE-1]]:11: Error: Marker type does not match member variant type
// CHECK-NOT: Error:
	  end;
       end;

begin
end.
