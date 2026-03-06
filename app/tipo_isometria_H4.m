function [ind,aa,bb,cc] = tipo_isometria_H4(M,prec)
%TIPO_ISOMETRIA_H4 Summary of this function goes here
%   Detailed explanation goes here
N=quat_mat_in_C(M);
pol=charpoly(N);

a_3=pol(2)/(-2);
a_2=pol(3);
a_1=pol(4)/(-2);

c1=a_1^2;
c2=a_2;
c3=a_3^2;

if norm(c1-c3)<prec && c2-(c1+2)<-prec
    ind=1;
elseif norm(c1-c3)<prec && c2-(c1+2)>prec
    ind=2;
elseif norm(c1-c3)<prec && norm(c2-(c1+2))<prec && (c1-4) > prec
    ind=3;
elseif norm(c1-c3)<prec && norm(c2-(c1+2))<prec && norm(c1-4)<prec
    ind=4;
elseif norm(c1-c3)<prec && norm(c2-(c1+2))<prec && (c1-4)<-prec
    ind=5;
else
    ind=6;
end

aa=c1-c3;
bb=c2-(c1+2);
cc=c1-4;


end

