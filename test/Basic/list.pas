// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program linkedlist;

type
   Link	     = ^ListEntry;
   ListEntry = record
		  next : Link;
		  x    : integer;
	       end;

var
   head	: Link;
   i	: integer;

procedure addLink(x : integer);

var
   t : Link;
   
begin
   new(t);
   t^.next := nil;
   t^.x := x;
   if head = nil then
   begin
      head := t;
   end
   else
   begin
      t^.next := head;
      head := t;
   end;
end; { addLink }


procedure print;

var
   t : Link;

begin
   t := head;
   while nil <> t do
   begin
      writeln(t^.x : 1);
      t := t^.next;
   end;
end;   

begin
   head := NIL;
   for i := 1 to 10 do
      addLink(i);
   print;
end.
// CHECK: 10
// CHECK-NEXT: 9
// CHECK-NEXT: 8
// CHECK-NEXT: 7
// CHECK-NEXT: 6
// CHECK-NEXT: 5
// CHECK-NEXT: 4
// CHECK-NEXT: 3
// CHECK-NEXT: 2
// CHECK-NEXT: 1
