// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

type
   t = record
	  case char of
	    'a' : (x: integer);
	    -'c' : (y: real);
// CHECK: [[@LINE-1]]:11: Error: Invalid negative constant
// CHECK-NOT: Error:
	  end;
       end;

begin
end.
