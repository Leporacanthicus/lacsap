// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program p;

uses unit_file2;

begin
   pp;
end.
// CHECK: good
