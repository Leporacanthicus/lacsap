// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   r =  record
	   x: integer;
	   y: integer;
	end;

const
   c = r[x:2; y:3];
   d = 4;

begin
   c.x := 4;
// CHECK: [[@LINE-1]]:12: Error: Assigning to a constant
end.
