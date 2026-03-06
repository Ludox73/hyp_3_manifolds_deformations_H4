%     t=3000;
%     aggiorna_var_t;

%     k=1.01;
    aggiorna_var_k;

    Tet_base(:,1)=[0; 0; 0; -1];
    Tet_base(:,2)=[0 ; 0; 0; 0];
    Tet_base(:,3)=[real(z_1_s) ;imag(z_1_s); 0; 0];
    Tet_base(:,4)=[1 ; 0; 0; 0];
    Tet_save=Tet_base;
    
    
    spost_x=1;
    spost_y=1;
    figure
    hold on
    
%     for passo_x=1:spost_x
%         
%         Tet_base=spost_long_tet(Tet_save, prec, a, b, z, w);
%         Tet_save=spost_long_tet(Tet_save, prec, a, b, z, w);
%         
%         for passo_y=1:spost_y
%             
%             Tet_base=spost_mer_tet(Tet_base, prec, a, b, z, w);
%             Disegna_dominio;
%         end
%         passo_x
%     end

    Tet_base(:,1)=[0; 0; 0; -1];
    Tet_base(:,2)=[0 ; 0; 0; 0];
    Tet_base(:,3)=[real(z_1_s) ;imag(z_1_s); 0; 0];
    Tet_base(:,4)=[1 ; 0; 0; 0];
    Tet_save=Tet_base;
    spost_x=3;
    spost_y=11;
    
    for passo_x=1:spost_x
        
        Tet_base=spost_long_tet(Tet_save, prec, a, b, z, w);
        Tet_save=spost_long_tet(Tet_save, prec, a, b, z, w);
        
        for passo_y=1:spost_y
            
            Tet_base=spost_mer_tet(Tet_base, prec, a, b, z, w);
            Disegna_dominio;
        end
        passo_x
    end
    hold off