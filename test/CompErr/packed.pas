// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   f = packed integer;
//CHECK: [[@LINE-1]]:15: Error: Expected 'array', 'record', 'file' or 'set' after 'packed'
begin
end.
