// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

procedure p;

  var
     a : integer;
     b : integer;
     a : integer;
// CHECK: [[@LINE-1]]:18: Error: Name 'a' is already defined

  begin
  end;

begin
end.
