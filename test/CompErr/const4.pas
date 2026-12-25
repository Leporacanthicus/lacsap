// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   r =  record
	   x: integer;
	   y: integer;
	end;

const
   d = bleh;
// CHECK: [[@LINE-1]]:8: Error: Invalid constant value
   c = r[x:2; y:3];

begin
end.
