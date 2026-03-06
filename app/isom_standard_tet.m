function M = isom_standard_tet(tet,faccia,prec)
% CREDO che restituisca la isometria che manda il tetraedro in quello di
% vertici 0 1 infty e z con imag(z)<0 e 0 1 infty la faccia su cui si deve
% incollare la roba

if faccia==1
    vertici=[2,1,3,4];
elseif faccia==2
    vertici=[1,2,3,4];
elseif faccia==3
    vertici=[1,3,2,4];
elseif faccia==4
    vertici=[1,4,2,3];
end

ver_quat=quaternion(tet');


M_1=quaternion( [1,0; 0,1], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0]);
if ver_quat(vertici(4))~=quaternion(0,0,0,-1)
    M_1=quaternion( [0,1; -1,0], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0]);
    M_1(2,2)=ver_quat(vertici(4));
end


for ind_ver=1:4
    ver_quat(ind_ver)=quat_mat_per_vett_hyp(M_1, ver_quat(ind_ver), prec);
end



M_2=quaternion( [1,0; 0,1], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0]);
if norm(ver_quat(vertici(1))-quaternion(0,0,0,0))>prec
    M_2=quaternion( [1, 0; 0,1], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0]);
    M_2(1,2)=-ver_quat(vertici(1));
end

for ind_ver=1:4
    ver_quat(ind_ver)=quat_mat_per_vett_hyp(M_2, ver_quat(ind_ver), prec);
end



[coord11,coord12,coord13] =parts(ver_quat(vertici(3)));
[coord21,coord22,coord23] =parts(ver_quat(vertici(2)));

v1=[coord11;coord12;coord13];
v2=[coord21;coord22;coord23];

Ma=Mat_ort(v2,v1);

q=rotm2quat_mia(Ma);
sqnorm=sqrt(norm(ver_quat(vertici(3))));

M_3=quaternion( [1,0; 0,1], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0]);
M_3(1,1)=q*(sqnorm)^-1;
M_3(2,2)=quat_star(quat_inv(q))*sqnorm;

for ind_ver=1:4
    ver_quat(ind_ver)=quat_mat_per_vett_hyp(M_3, ver_quat(ind_ver), prec);
end

M=quat_mat_per_mat(M_3,quat_mat_per_mat(M_2,M_1));
    
end

