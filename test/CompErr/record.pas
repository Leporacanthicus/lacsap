// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rec;

type
   r = record
	  a : integer;
	  b : integer;
	  a : integer;
// CHECK: [[@LINE-1]]:16: Error: Duplicate field name 'a' in record
// CHECK-NOT: Error:
       end;

begin
end.
