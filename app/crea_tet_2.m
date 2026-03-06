function [tet2,tip2] = crea_tet_2(tet1,tip1,faccia, prec, a, b, z, w)
%CALCOLA_TETRAEDRI Summary of this function goes here
%   Detailed explanation goes here

z_2=1/(1-z);
z_1=1-1/z;
w_2=1/(1-w);
w_1=1-1/w;

Mat=isom_standard_tet(tet1,faccia,prec);
Mat_1=quat_mat_inv(Mat);

vert_st_1=quaternion(0,0,0,0);
vert_st_2=quaternion(1,0,0,0);
vert_st_3=quaternion(0,0,0,-1);

if tip1==1 && faccia==1
    b=b;
    Rot=[1,0,0; 0, cos(-2*b),-sin(-2*b) ; 0, sin(-2*b),cos(-2*b)];

    w=(conj(w)^-1);
    vert=[real(w); imag(w); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=2;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    
elseif tip1==1 && faccia==2
    a=a;
    Rot=[1,0,0; 0, cos(2*a),-sin(2*a) ; 0, sin(2*a),cos(2*a)];

    w=w;
    vert=[real(w); imag(w); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=2;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_3);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_1);
    
elseif tip1==1 && faccia==3
    b=b;
    Rot=[1,0,0; 0, cos(-2*b),-sin(-2*b) ; 0, sin(-2*b),cos(-2*b)];

    w=conj(w_2^-1);
    vert=[real(w); imag(w); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=2;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_3 );
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2 );
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_1 );

elseif tip1==1 && faccia==4
    a=a;
    Rot=[1,0,0; 0, cos(2*a),-sin(2*a) ; 0, sin(2*a),cos(2*a)];

    w=w_1;
    vert=[real(w); imag(w); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=2;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1 );
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_3 );
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2 );
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot);
    
    
elseif tip1==2 && faccia==1
    b=b;
    Rot=[1,0,0; 0, cos(-2*b),-sin(-2*b) ; 0, sin(-2*b),cos(-2*b)];

    z=conj(z^-1);
    vert=[real(z); imag(z); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=1;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_3 );
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_2 );
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot );
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_1 );
    
elseif tip1==2 && faccia==2
    a=a;
    Rot=[1,0,0; 0, cos(2*a),-sin(2*a) ; 0, sin(2*a),cos(2*a)];

    z=z;
    vert=[real(z); imag(z); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=1;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_3 );
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot );
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2);
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_1 );
    
elseif tip1==2 && faccia==3
    b=b;
    Rot=[1,0,0; 0, cos(-2*b),-sin(-2*b) ; 0, sin(-2*b),cos(-2*b)];

    z=conj(z_2^-1);
    vert=[real(z); imag(z); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=1;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot );
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_3 );
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2 );
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, vert_st_1 );
    
elseif tip1==2 && faccia==4
    a=a;
    Rot=[1,0,0; 0, cos(2*a),-sin(2*a) ; 0, sin(2*a),cos(2*a)];

    z=z_1;
    vert=[real(z); imag(z); 0];

    vert_rot=Rot*vert;
    quat_vert_rot=quaternion([vert_rot', 0]);
    
    tip2=1;
    quat_vert_1 = quat_mat_per_vett_hyp(Mat_1, vert_st_1 );
    quat_vert_2 = quat_mat_per_vett_hyp(Mat_1, vert_st_3 );
    quat_vert_3 = quat_mat_per_vett_hyp(Mat_1, vert_st_2 );
    quat_vert_4 = quat_mat_per_vett_hyp(Mat_1, quat_vert_rot );

end

tet2=zeros(4,4);


[tet2(1,1),tet2(2,1),tet2(3,1),tet2(4,1)] = parts(quat_vert_1);
[tet2(1,2),tet2(2,2),tet2(3,2),tet2(4,2)] = parts(quat_vert_2);
[tet2(1,3),tet2(2,3),tet2(3,3),tet2(4,3)] = parts(quat_vert_3);
[tet2(1,4),tet2(2,4),tet2(3,4),tet2(4,4)] = parts(quat_vert_4);


end

