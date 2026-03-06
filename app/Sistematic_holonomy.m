
indici_tipo_Mat_O=zeros(2*num_int,4);
Iden_mat=quaternion( [1,0; 0,1], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0]);

for t=1:1:1000
    a=a_1(t);
    b=b_1(t);
    
    z=z_0(t);
    w=w_0(t);
    
    Tet_base(:,1)=[0; 0; 0; -1];
    Tet_base(:,2)=[0 ; 0; 0; 0];
    Tet_base(:,3)=[real(z_1(t)) ;imag(z_1(t)); 0; 0];
    Tet_base(:,4)=[1 ; 0; 0; 0];
    
    Tet_2=crea_tet_2( Tet_base, 1, 2, prec, a, b, z, w);
    Tet_3=crea_tet_2( Tet_2, 2, 1, prec, a, b, z, w);
    
    Tet_P=Tet_3;
    
    M4=isom_standard_tet(Tet_base,1,prec);
    M5=isom_standard_tet(Tet_3,1,prec);
    
    Mat_Mer=quat_mat_per_mat(quat_mat_inv(M5),M4);
    
    Tet_2=crea_tet_2( Tet_base, 1, 2, prec, a, b, z, w);
    Tet_3=crea_tet_2( Tet_2, 2, 3, prec, a, b, z, w);
    Tet_4=crea_tet_2( Tet_3, 1, 4, prec, a, b, z, w);
    Tet_5=crea_tet_2( Tet_4, 2, 2, prec, a, b, z, w);
    Tet_6=crea_tet_2( Tet_5, 1, 4, prec, a, b, z, w);
    Tet_7=crea_tet_2( Tet_6, 2, 1, prec, a, b, z, w);
    Tet_8=crea_tet_2( Tet_7, 1, 2, prec, a, b, z, w);
    Tet_9=crea_tet_2( Tet_8, 2, 4, prec, a, b, z, w);
    
%     Tet_P1=Tet_9;
    
    M6=isom_standard_tet(Tet_9,1,prec);
    
    Mat_Par=quat_mat_per_mat(quat_mat_inv(M6),M4);
    
%     quat_mat_per_mat(quat_mat_per_mat(quat_mat_per_mat(quat_mat_inv(Mat_Par),quat_mat_inv(Mat_Mer)),Mat_Par),Mat_Mer);
    n(t)=norm(norm( Iden_mat - quat_mat_per_mat(quat_mat_pot(Mat_Par,-2),quat_mat_pot(Mat_Mer,11))));
    [indici_tipo_Mat_O(t,1),indici_tipo_Mat_O(t,2),indici_tipo_Mat_O(t,3),indici_tipo_Mat_O(t,4)]=tipo_isometria_H4(Mat_Mer,prec);
    
%     Tet_2=crea_tet_2( Tet_P1, 1, 2, prec, a, b, z, w);
%     Tet_3=crea_tet_2( Tet_2, 2, 1, prec, a, b, z, w);
%     
%     Tet_2=crea_tet_2( Tet_P, 1, 2, prec, a, b, z, w);
%     Tet_3=crea_tet_2( Tet_2, 2, 3, prec, a, b, z, w);
%     Tet_4=crea_tet_2( Tet_3, 1, 4, prec, a, b, z, w);
%     Tet_5=crea_tet_2( Tet_4, 2, 2, prec, a, b, z, w);
%     Tet_6=crea_tet_2( Tet_5, 1, 4, prec, a, b, z, w);
%     Tet_7=crea_tet_2( Tet_6, 2, 1, prec, a, b, z, w);
%     Tet_8=crea_tet_2( Tet_7, 1, 2, prec, a, b, z, w);
%     Tet_9=crea_tet_2( Tet_8, 2, 4, prec, a, b, z, w);

if mod(t,50)==0
    t
end

end