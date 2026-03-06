quanti_k=100;
quanti_x=20;
quanti_y=20;

M=zeros(quanti_k,quanti_x,quanti_y);
Tet_sp_x=zeros(quanti_x,4,4);
Tet_sp_y=zeros(quanti_y,4,4);

for ind=1:quanti_k
    k=1.1+0.001*ind;
    aggiorna_var_k;

    Tet_base(:,1)=[0; 0; 0; -1];
    Tet_base(:,2)=[0 ; 0; 0; 0];
    Tet_base(:,3)=[real(z_1_s) ;imag(z_1_s); 0; 0];
    Tet_base(:,4)=[1 ; 0; 0; 0];
    Tet_save=Tet_base;

       

    for in1=1:quanti_x
        Tet_base=spost_long_tet(Tet_base, prec, a, b, z, w);
        Tet_sp_x(in1,:,:)=Tet_base;
    end

    for in2=1:quanti_y
        Tet_save=spost_mer_tet(Tet_save, prec, a, b, z, w);
        Tet_sp_y(in2,:,:)=Tet_save;
    end
    
    for in1=1:quanti_x
        for in2=1:quanti_y
            for qwe=1:4
            T1=zeros(4,4);
            T2=zeros(4,4);
            for qwe=1:4
                for qwe2=1:4
                    T1(qwe,qwe2)=Tet_sp_x(in1,qwe,qwe2);
                    T2(qwe,qwe2)=Tet_sp_y(in2,qwe,qwe2);
                end
            end
            M1=isom_standard_tet(T1,1,prec);
            M2=isom_standard_tet(T2,1,prec);
            M(ind,in1,in2)=norm(norm(M1-M2));
    end
    
end
in1
end
ind
end