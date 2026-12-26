// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rec;

type
   r = record
	  a  : integer;
	  b  : integer
// CHECK: [[@LINE-1]]:9: Error: Expected ';', got 'identifier'
	  c  : integer;
// CHECK-NOT : Error:
       end;  

begin
end.
