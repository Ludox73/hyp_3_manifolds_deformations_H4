if type_def=='1'

alpha2=vpa(acos(sym((k^4+k^2-1)/(2*k^3))));

z=double(conj( ( k*exp(1i*alpha2) )^-1));
w=z;
z_1_s=1-1/z;

a=pi/2-double(vpa(atan(sym( k * ( 2*k + sqrt(D_fun(k)) ) / (2*k^2-1) * sqrt( (D_fun(k) - 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) ))));
b=pi/2-double(vpa(atan(sym((- 1 / k * sqrt( (D_fun(k) - 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) )))));


else
    

alpha2=vpa(acos(sym((k^4+k^2-1)/(2*k^3))));

z=double(conj( ( k*exp(1i*alpha2) )^-1));
w=z;
z_1_s=1-1/z;

a=pi/2-double(atan(sym( k * ( 2*k - sqrt(D_fun(k)) ) / (2*k^2-1) * sqrt( (D_fun(k) + 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) )));
b=pi/2-double(atan(sym(- 1 / k * sqrt( (D_fun(k) + 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) )));

end
if k==1
    a=0;
    b=0;
end

if type_def=='2'
    if norm(k-sqrt(2))<1e-12
        a=pi/2;
        b=pi;
    end
end