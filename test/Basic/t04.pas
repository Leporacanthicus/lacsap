// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program roman(output);

{ Borrowed from the Gnu Pascal tests }
var
        x,y: integer;
begin
        y := 1;
        repeat
                x := y;
	        write(y:10, ' ');
                while x >= 1000 do
                begin
                        write('m');
                        x := x-1000
                end;
                while x >= 500 do
                begin
                        write('d');
                        x := x-500
                end;
                while x >= 100 do
                begin
                        write('c');
                        x := x-100
                end;
                if x >= 50 then
                begin
                        write('l');
                        x := x-50
                end;
                while x >= 10 do
                begin
                        write('x');
                        x := x-10
                end;
                if x >= 5 then
                begin
                        write('v');
                        x := x-5
                end;
                while x >= 1 do
                begin
                        write('i');
                        x := x-1
                end;
                writeln;
                y := 2*y;
        until y > 5000
end.
// CHECK: 1 i
// CHECK: 2 ii
// CHECK: 4 iiii
// CHECK: 8 viii
// CHECK: 16 xvi
// CHECK: 32 xxxii
// CHECK: 64 lxiiii
// CHECK: 128 cxxviii
// CHECK: 256 cclvi
// CHECK: 512 dxii
// CHECK: 1024 mxxiiii
// CHECK: 2048 mmxxxxviii
// CHECK: 4096 mmmmlxxxxvi











