k=1;
a=a_1(k);
b=b_1(k);

z=z_0(k);
w=w_0(k);


Tet_base1(:,1)=[0 ; 0; 0; 0];
Tet_base1(:,2)=[1 ; 0; 0; 0];
Tet_base1(:,3)=[real(z) ; imag(z); 0; 0];
Tet_base1(:,4)=[0 ; 0; 0; -1];

T_2=crea_tet_2( Tet_base1, 1, 4, prec, a, b, z, w);
T_3=crea_tet_2( T_2, 2, 2, prec, a, b, z, w);

T_4=crea_tet_2( Tet_base1, 1, 3, prec, a, b, z, w);
T_5=crea_tet_2( T_4, 2, 1, prec, a, b, z, w);

T_6=crea_tet_2( Tet_base1, 1, 4, prec, a, b, z, w);
T_7=crea_tet_2( T_6, 2, 3, prec, a, b, z, w);


M1=isom_standard_tet(Tet_base1,1,prec);
M2=isom_standard_tet(T_3,1,prec);
M3=isom_standard_tet(T_5,1,prec);
M4=isom_standard_tet(T_7,1,prec);

Mat_J=quat_mat_per_mat(quat_mat_inv(M2),M1);
Mat_F=quat_mat_per_mat(quat_mat_inv(M3),M1);
Mat_R=quat_mat_per_mat(quat_mat_inv(M4),M1);

quat_mat_per_mat(Mat_R,Mat_F)

% Mat_F1=quat_mat_per_mat(quat_mat_inv(M2),M1);
% Mat_F=quaternion(  [0,0; 0,0], [1,0; 0,-1],  [0,0; 0,0], [0,0; 0,0]);
% norm(Mat_F1-Mat_F)
% 
% Mat_O=quat_mat_per_mat(quat_mat_inv(M5),M4);
% 
% Mat_I=quat_mat_per_mat(quat_mat_per_mat(Mat_F,Mat_O),Mat_F)
% 
% 
% % prova relazione
% quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_inv(Mat_I),quat_mat_inv(Mat_I)),quat_mat_inv(Mat_O)),quat_mat_inv(Mat_O)),Mat_I),quat_mat_inv(Mat_O)),quat_mat_inv(Mat_O)),quat_mat_inv(Mat_I)),quat_mat_inv(Mat_I)),Mat_O);
% 
% norm(quaternion( [1,0; 0,1], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0])-quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_inv(Mat_I),quat_mat_inv(Mat_I)),quat_mat_inv(Mat_O)),quat_mat_inv(Mat_O)),Mat_I),quat_mat_inv(Mat_O)),quat_mat_inv(Mat_O)),quat_mat_inv(Mat_I)),quat_mat_inv(Mat_I)),Mat_O));
% C=quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(Mat_F,quat_mat_inv(Mat_O)),quat_mat_inv(Mat_O)),Mat_F),quat_mat_inv(Mat_O)),quat_mat_inv(Mat_O)),Mat_F),Mat_O);
% C=quat_mat_per_mat(C,C)
% 
% 
% 
% T1=Tet_base1;
% T2=crea_tet_2( T1, 15, 3, prec, phi, theta, alpha, z, w);
% T3=crea_tet_2( T2, 25, 1, prec, phi, theta, alpha, z, w);
% 
% N1=isom_standard_tet(T2,1,prec);
% N2=isom_standard_tet(T3,1,prec);
% 
% O_vera=quat_mat_per_mat(quat_mat_inv(N2),N1);
% 
% T1=Tet_base1;
% T2=crea_tet_2( T1, 15, 2, prec, phi, theta, alpha, z, w);
% T3=crea_tet_2( T2, 26, 1, prec, phi, theta, alpha, z, w);
% 
% N1=isom_standard_tet(T2,1,prec);
% N2=isom_standard_tet(T3,1,prec);
% 
% I_vera=quat_mat_per_mat(quat_mat_inv(N2),N1)
% % I_vera=quat_mat_inv(I_vera)
% 
% 
% T1=Tet_base1;
% T2=crea_tet_2( T1, 15, 2, prec, phi, theta, alpha, z, w);
% T3=crea_tet_2( T2, 26, 4, prec, phi, theta, alpha, z, w);
% 
% N1=isom_standard_tet(T2,1,prec);
% N2=isom_standard_tet(T3,1,prec);
% 
% I_vera_2=quat_mat_per_mat(quat_mat_inv(N2),N1);
% 
% 
% quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_inv(I_vera),quat_mat_inv(I_vera)),quat_mat_inv(O_vera)),quat_mat_inv(O_vera)),I_vera),quat_mat_inv(O_vera)),quat_mat_inv(O_vera)),quat_mat_inv(I_vera)),quat_mat_inv(I_vera)),O_vera);
% 
% Prova_I=quat_mat_per_mat(quat_mat_per_mat(Mat_F,O_vera),Mat_F);
% norm(Prova_I-I_vera)