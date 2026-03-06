    aggiorna_var_k

    Tet_base(:,1)=[0; 0; 0; -1];
    Tet_base(:,2)=[0 ; 0; 0; 0];
    Tet_base(:,3)=[real(z_1_s) ;imag(z_1_s); 0; 0];
    Tet_base(:,4)=[1 ; 0; 0; 0];
    Tet_save=Tet_base;

    M4=isom_standard_tet(Tet_base,1,prec);
    
    vertici_dominio=zeros(4,10);
    vertici_dominio(4,:)=ones(1,10);
    vertici_dominio(1:3,1:3)=[[0;0;0],[real(z_1_s) ;imag(z_1_s); 0],[1;0;0]];
    T2=crea_tet_2( Tet_base, 1, 2, prec, a, b, z, w);
    vertici_dominio(1:3,4)=T2(1:3,2);
    T=crea_tet_2( T2, 2, 3, prec, a, b, z, w);
    vertici_dominio(1:3,5)=T(1:3,1);
    T=crea_tet_2( T, 1, 4, prec, a, b, z, w);
    vertici_dominio(1:3,6)=T(1:3,4);
    T=crea_tet_2( T, 2, 2, prec, a, b, z, w);
    vertici_dominio(1:3,7)=T(1:3,2);
    T=crea_tet_2( T, 1, 4, prec, a, b, z, w);
    vertici_dominio(1:3,8)=T(1:3,4);
    T=crea_tet_2( T, 2, 1, prec, a, b, z, w);
    vertici_dominio(1:3,9)=T(1:3,3);
    T=crea_tet_2( T, 1, 2, prec, a, b, z, w);
    vertici_dominio(1:3,10)=T(1:3,2);
    T=crea_tet_2( T, 2, 4, prec, a, b, z, w);
    
    M6=isom_standard_tet(T,1,prec);
    Mat_Par=quat_mat_per_mat(quat_mat_inv(M6),M4);
    
    T=crea_tet_2( T2, 2, 1, prec, a, b, z, w);
    M5=isom_standard_tet(T,1,prec);
    Mat_Mer=quat_mat_per_mat(quat_mat_inv(M5),M4);
    
    Aff_Par=quat_mat2aff(Mat_Par);
    Aff_Mer=quat_mat2aff(Mat_Mer);
    
    figure
    hold on
    
    if L_style==0
%         Questo se si vuole il dominio a L
        Draw_domain
        ver_backup=vertici_dominio;
    for passo_x=1:spost_x
        vertici_dominio=Aff_Par*vertici_dominio;
        Draw_domain;
    end
    vertici_dominio=ver_backup;
    for passo_y=1:spost_y  
        vertici_dominio=Aff_Mer*vertici_dominio;
        Draw_domain;
    end
    
    else
% questo per il quadrato
ver_backup=vertici_dominio;
    for passo_x=1:spost_x
        
        vertici_dominio=Aff_Par*ver_backup;
        ver_backup=Aff_Par*ver_backup;
        
        for passo_y=1:spost_y
            
             vertici_dominio=Aff_Mer*vertici_dominio;
        Draw_domain;
        end
        
    end
    end
    hold off