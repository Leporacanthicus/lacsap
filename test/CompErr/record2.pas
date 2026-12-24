// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rec;

type
   r = record
	  a b : integer;
// CHECK: [[@LINE-1]]:6: Error: Unable to parse record or class
       end;

begin
end.
