// RUN: not %lacsap %s 2>&1 | FileCheck %s
program q;

type c = class
   i:  integer;
           procedure p;
	 end;

procedure c.p;
begin
   writeln("In p");
end;

procedure c.p;
// CHECK: [[@LINE-1]]:11: Error: Duplicate defintion of p
// Note: Line above is incorrect.
begin
   writeln("in q");
end;

var
   x : c;

begin
   x.p;
end.
