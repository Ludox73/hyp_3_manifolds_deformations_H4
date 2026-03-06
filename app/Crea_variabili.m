num_int=2000;
alpha=zeros(1,2*num_int);
beta=zeros(1,2*num_int);
gamma=zeros(1,2*num_int);
a_1=zeros(1,2*num_int);
a_2=zeros(1,2*num_int);
b_1=zeros(1,2*num_int);
b_2=zeros(1,2*num_int);
z_0=zeros(1,2*num_int);
z_1=zeros(1,2*num_int);
z_2=zeros(1,2*num_int);
w_0=zeros(1,2*num_int);
w_1=zeros(1,2*num_int);
w_2=zeros(1,2*num_int);


K=linspace(1,(1+sqrt(5))/2,num_int);
K_2=linspace((1+sqrt(5))/2,sqrt(2),num_int);
K=[K,K_2];
% K=sqrt(2);
for h=1:num_int
    k=K(h);
    alpha(h)=vpa(acos(sym((k^4+k^2-1)/(2*k^3))));
    beta(h)=vpa(acos(sym((1+k^4-k^2)/(2*k^2))));
    gamma(h)=vpa(acos(sym((-k^4+k^2+1)/(2*k))));
    a_1(h)=vpa(atan(sym( k * ( 2*k + sqrt(D_fun(k)) ) / (2*k^2-1) * sqrt( (D_fun(k) - 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) )));
    b_1(h)=vpa(atan(sym((- 1 / k * sqrt( (D_fun(k) - 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) ))));
    z_0(h)=conj( ( k*exp(1i*alpha(h)) )^-1);
    w_0(h)=z_0(h);
    z_2(h)=1/(1-z_0(h));
    z_1(h)=1-1/z_0(h);
    w_2(h)=1/(1-w_0(h));
    w_1(h)=1-1/w_0(h);
    D(h)=D_fun(k);
end

for h=1:num_int
    k=K(num_int+h);
    alpha(num_int+h)=vpa(acos(sym((k^4+k^2-1)/(2*k^3))));
    beta(num_int+h)=vpa(acos(sym((1+k^4-k^2)/(2*k^2))));
    gamma(num_int+h)=vpa(acos(sym((-k^4+k^2+1)/(2*k))));
    a_1(num_int+h)=vpa(atan(sym( k * ( 2*k - sqrt(D_fun(k)) ) / (2*k^2-1) * sqrt( (D_fun(k) + 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) )));
    b_1(num_int+h)=vpa(atan(sym(- 1 / k * sqrt( (D_fun(k) + 2*k*sqrt(D_fun(k))) / ((k^2-2)*(k^2-1))) )));
    z_0(num_int+h)=conj((k*exp(1i*alpha(num_int+h)))^-1);
    w_0(num_int+h)=z_0(num_int+h);
    z_2(num_int+h)=1/(1-z_0(num_int+h));
    z_1(num_int+h)=1-1/z_0(num_int+h);
    w_2(num_int+h)=1/(1-w_0(num_int+h));
    w_1(num_int+h)=1-1/w_0(num_int+h);
    D(num_int+h)=D_fun(k);
end


a_1=pi/2-a_1;
b_1=pi/2-b_1;


