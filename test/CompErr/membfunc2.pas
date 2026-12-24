// RUN: not %lacsap %s 2>&1 | FileCheck %s
program q;

type c = class
   i:  integer;
           procedure p;
	 end;

procedure c.p
// CHECK: [[@LINE]]:1: Error: Expected ';', got 'begin'
begin
   writeln("in p");
end;

var
   x : c;

begin
   x.p;
end.
