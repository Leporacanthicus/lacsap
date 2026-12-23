// RUN: %lacsap %s && ./%{s:stem} < ./%{s:stem}.in | FileCheck %s
program course;

const
   EPS = 1e-15;
   R2D = 57.295779513082320876798154814105;
   D2R =  0.01745329251994329576923690768489;


function CourseInitial(lat1, lon1, lat2, lon2 : real): real;

var
   radLat1, radLat2 : real;
   radDeltaLon	    : real;
   tc		    : real;

begin
   radLat1 := D2R *  lat1;
   radLat2 := D2R *  lat2;
   radDeltaLon := D2R * (lon2 - lon1);

   if cos(radLat1) < EPS then
   begin
      if radLat1 > 0 then 
	 tc := 180
      else 
	 tc := 0;
   end else begin
      tc := R2D * arctan2(sin(radDeltaLon),
			cos(radLat1) * tan(radLat2) - sin(radLat1) * cos(radDeltaLon));
   end;

   if abs(tc) < EPS then
      tc := 0
   else
      tc := tc + 360;

   tc := fmod(tc, 360);

   CourseInitial := tc;
end;

type
   LatLon =  record
		lat, lon : real;
	     end;	 
   
   CoursePoint = record
		    a, b :  LatLon;
		 end;

const
   SIZE	= 100;

var
   cps : array [1..SIZE] of CoursePoint;
   tc  : array [1..SIZE] of real;

function ReadLatLon: LatLon;

var
   l : LatLon;
begin
   read(l.lat, l.lon);
   ReadLatLon := l;
end; { RandomLatLon }

var
   i   : integer;
   tot : real;
   cl  : real;
begin
   for i := 1 to SIZE do
   begin
      cps[i].a := ReadLatLon();
      cps[i].b := ReadLatLon();
   end;
   for i := 1 to SIZE do
   begin
      tc[i] := CourseInitial(cps[i].a.lat, cps[i].a.lon, cps[i].b.lat, cps[i].b.lon);
   end;

   tot := 0;
   for i := 1 to SIZE do
   begin
      tot := tot + tc[i];
      writeln('tc[', i:1, ']=', tc[i]:8:5);
   end;

   writeln('Sum of courses: ', tot:12:2);
end.
// CHECK: tc[1]=351.85861
// CHECK: tc[2]=48.39247
// CHECK: tc[3]=303.45602
// CHECK: tc[4]=287.39934
// CHECK: tc[5]=353.36513
// CHECK: tc[6]= 8.64319
// CHECK: tc[7]=36.85639
// CHECK: tc[8]=32.43080
// CHECK: tc[9]=353.85771
// CHECK: tc[10]=244.46851
// CHECK: tc[11]=10.43411
// CHECK: tc[12]=357.35864
// CHECK: tc[13]=356.34341
// CHECK: tc[14]=297.26096
// CHECK: tc[15]=16.32204
// CHECK: tc[16]=85.85498
// CHECK: tc[17]=355.95881
// CHECK: tc[18]=358.20930
// CHECK: tc[19]=339.44496
// CHECK: tc[20]=244.49232
// CHECK: tc[21]=273.81364
// CHECK: tc[22]=61.72613
// CHECK: tc[23]=330.76009
// CHECK: tc[24]=299.16744
// CHECK: tc[25]=359.21303
// CHECK: tc[26]=337.06346
// CHECK: tc[27]=355.18601
// CHECK: tc[28]=197.15437
// CHECK: tc[29]=17.02197
// CHECK: tc[30]=26.79094
// CHECK: tc[31]=348.37769
// CHECK: tc[32]=35.37045
// CHECK: tc[33]=25.63686
// CHECK: tc[34]=86.69864
// CHECK: tc[35]=299.30655
// CHECK: tc[36]=38.78781
// CHECK: tc[37]=254.93074
// CHECK: tc[38]=25.29644
// CHECK: tc[39]=340.62385
// CHECK: tc[40]=61.05805
// CHECK: tc[41]=318.67993
// CHECK: tc[42]=356.94455
// CHECK: tc[43]=119.36394
// CHECK: tc[44]=310.71522
// CHECK: tc[45]=272.86290
// CHECK: tc[46]=335.50524
// CHECK: tc[47]=358.55082
// CHECK: tc[48]=359.01173
// CHECK: tc[49]=195.16105
// CHECK: tc[50]=351.82751
// CHECK: tc[51]=15.46359
// CHECK: tc[52]=354.08336
// CHECK: tc[53]=329.10424
// CHECK: tc[54]=283.56226
// CHECK: tc[55]=72.50064
// CHECK: tc[56]=357.29813
// CHECK: tc[57]=16.75719
// CHECK: tc[58]=295.15988
// CHECK: tc[59]=266.51875
// CHECK: tc[60]=39.23510
// CHECK: tc[61]=282.51791
// CHECK: tc[62]=39.35890
// CHECK: tc[63]=311.28046
// CHECK: tc[64]=358.68400
// CHECK: tc[65]=40.22980
// CHECK: tc[66]=355.62880
// CHECK: tc[67]=43.54373
// CHECK: tc[68]=117.59976
// CHECK: tc[69]=22.72162
// CHECK: tc[70]= 0.00000
// CHECK: tc[71]=302.78281
// CHECK: tc[72]=27.64835
// CHECK: tc[73]=32.68777
// CHECK: tc[74]=357.32385
// CHECK: tc[75]=332.20322
// CHECK: tc[76]=106.39222
// CHECK: tc[77]=306.43608
// CHECK: tc[78]=342.75550
// CHECK: tc[79]=254.34658
// CHECK: tc[80]= 2.96329
// CHECK: tc[81]=337.81000
// CHECK: tc[82]= 0.47914
// CHECK: tc[83]=193.90700
// CHECK: tc[84]=338.14827
// CHECK: tc[85]= 8.48534
// CHECK: tc[86]=313.71158
// CHECK: tc[87]=326.24813
// CHECK: tc[88]=316.62844
// CHECK: tc[89]=145.80039
// CHECK: tc[90]=57.09953
// CHECK: tc[91]= 0.00000
// CHECK: tc[92]=64.85996
// CHECK: tc[93]=76.16420
// CHECK: tc[94]=333.28840
// CHECK: tc[95]=220.47977
// CHECK: tc[96]=219.15003
// CHECK: tc[97]= 3.02269
// CHECK: tc[98]=277.71636
// CHECK: tc[99]=357.03420
// CHECK: tc[100]=12.73671
// CHECK: Sum of courses:     20464.57
