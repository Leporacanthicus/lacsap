// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
// RUN: %lacsap %s -O2 && ./%{s:stem} | FileCheck %s
// RUN: %lacsap %s -O3 && ./%{s:stem} | FileCheck %s
program bench2(output);
    const size = 10;
    var i, j: integer; a: array[1..size,1..size] of char; ch: char;

procedure print;
var i, j: integer;
begin
    for i := 1 to size do begin
        for j := 1 to size do
            write(a[i,j]);
        writeln
    end
end;

begin
    for i := 1 to size do
        for j := 1 to size do
             a[i,j] := chr(ord('a')+2*i+j-2);
    print;
    for i := 1 to size do
        for j := i+1 to size do
             begin ch := a[i,j]; a[i,j] := a[j,i]; a[j,i] := ch end;
    writeln; print
end.
// CHECK: bcdefghijk
// CHECK: defghijklm
// CHECK: fghijklmno
// CHECK: hijklmnopq
// CHECK: jklmnopqrs
// CHECK: lmnopqrstu
// CHECK: nopqrstuvw
// CHECK: pqrstuvwxy
// CHECK: rstuvwxyz{
// CHECK: tuvwxyz{|}

// CHECK: bdfhjlnprt
// CHECK: cegikmoqsu
// CHECK: dfhjlnprtv
// CHECK: egikmoqsuw
// CHECK: fhjlnprtvx
// CHECK: gikmoqsuwy
// CHECK: hjlnprtvxz
// CHECK: ikmoqsuwy{
// CHECK: jlnprtvxz|
// CHECK: kmoqsuwy{}
