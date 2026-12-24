// RUN: not %lacsap %s 2>&1 | FileCheck %s
program q;

type c = class
   i:  integer;
           procedure p;
	 end;

procedure c.q;
// CHECK: [[@LINE-1]]:15: Error: Member function 'q' not found in 'c'
begin
   writeln("in q");
end;

var
   x : c;

begin
   x.p;
end.
