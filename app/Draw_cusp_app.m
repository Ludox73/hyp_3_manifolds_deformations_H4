    aggiorna_var_k

    Tet_base(:,1)=[0; 0; 0; -1];
    Tet_base(:,2)=[0 ; 0; 0; 0];
    Tet_base(:,3)=[real(z_1_s) ;imag(z_1_s); 0; 0];
    Tet_base(:,4)=[1 ; 0; 0; 0];
    Tet_save=Tet_base;


    figure
    hold on
    
    if L_style==0
        Disegna_dominio;
        Tet_save1=Tet_base;
    for passo_x=1:spost_x
        Tet_base=spost_long_tet(Tet_base, prec, a, b, z, w);
        Disegna_dominio;
    end
    Tet_base=Tet_save1;
    for passo_y=1:spost_y  
        Tet_base=spost_mer_tet(Tet_base, prec, a, b, z, w);
        Disegna_dominio;
    end
    else

    for passo_x=1:spost_x
        
        Tet_base=spost_long_tet(Tet_save, prec, a, b, z, w);
        Tet_save=spost_long_tet(Tet_save, prec, a, b, z, w);
        
        for passo_y=1:spost_y
            
            Tet_base=spost_mer_tet(Tet_base, prec, a, b, z, w);
            Disegna_dominio;
        end
        
    end
    end
    hold off