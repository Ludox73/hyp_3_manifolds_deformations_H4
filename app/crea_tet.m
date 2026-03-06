function [tet2,tip2] = crea_tet(tet1,tip1,faccia, prec, phi, theta, alpha, z, w)
%CALCOLA_TETRAEDRI Summary of this function goes here
%   Detailed explanation goes here

if tip1==15 || tip1==16
    tip1=1;
elseif tip1==25 || tip1==26
    tip1=2;
end


Mat=isom_standard_tet(tet1,faccia,prec);
Mat_1=quat_mat_inv(Mat);

vert_st_1=quaternion(0,0,0,0);
vert_st_2=quaternion(1,0,0,0);
vert_st_3=quaternion(0,0,0,-1);

if tip1==1 && faccia==1
    Rot=[1,0,0; 0, cos(theta),-sin(theta) ; 0, sin(theta),cos(theta)];
    a=1/(1-z);
    a=conj(a^-1);
    vert=[real(a); imag(a); 0];
    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=1;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    
elseif tip1==1 && faccia==2
    vert=[real(w); imag(w); 0];
    quat_vert=quaternion([vert', 0]);
    
    tip2=2; 
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, quat_vert);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    
elseif tip1==1 && faccia==3
    a=w;
    a=conj(a^-1);
    vert=[real(a); imag(a); 0];
    quat_vert=quaternion([vert', 0]);
    
    tip2=2; 
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, quat_vert);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);


elseif tip1==1 && faccia==4
    Rot=[1,0,0; 0, cos(-theta),-sin(-theta) ; 0, sin(-theta),cos(-theta)];
    a=1/(1-z);
%     a=conj(a^-1);
    vert=[real(a); imag(a); 0];
    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=1; 
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    
    
elseif tip1==2 && faccia==1
    Rot=[1,0,0; 0, cos(-phi),-sin(-phi) ; 0, sin(-phi),cos(-phi)];
    a=1/(1-w);
    a=conj(a^-1);
    vert=[real(a); imag(a); 0];
    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=2; 
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    
elseif tip1==2 && faccia==2
    a=z;
%     a=conj(a^-1);
    vert=[real(a); imag(a); 0];
    quat_vert=quaternion([vert', 0]);
    
    tip2=1; 
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, quat_vert);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    
elseif tip1==2 && faccia==3
    a=z;
    a=conj(a^-1);
    vert=[real(a); imag(a); 0];
    quat_vert=quaternion([vert', 0]);
    
    tip2=1; 
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, quat_vert);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    
elseif tip1==2 && faccia==4
    Rot=[1,0,0; 0, cos(phi),-sin(phi) ; 0, sin(phi),cos(phi)];
    a=1/(1-w);
%     a=conj(a^-1);
    vert=[real(a); imag(a); 0];
    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=2; 
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    
end

tet2=zeros(4,4);


[tet2(1,1),tet2(2,1),tet2(3,1),tet2(4,1)] = parts(quat_vert_1);
[tet2(1,2),tet2(2,2),tet2(3,2),tet2(4,2)] = parts(quat_vert_2);
[tet2(1,3),tet2(2,3),tet2(3,3),tet2(4,3)] = parts(quat_vert_3);
[tet2(1,4),tet2(2,4),tet2(3,4),tet2(4,4)] = parts(quat_vert_4);


end

