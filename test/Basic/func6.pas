// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program p;

type s2 = string(2);

function a: s2;

procedure b;

begin
   a := 'ok';
end;

begin
   writeln('b');
   b;
end;


begin
   writeln(a);
end.
// CHECK: b
// CHECK: ok
