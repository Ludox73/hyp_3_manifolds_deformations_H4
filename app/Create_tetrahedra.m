totale_tetraedri=1000;

prec=10^-3;

for tempo=100
z=z_0(tempo);
w=w_0(tempo);
a=a_1(tempo);
b=b_1(tempo);

Tetraedri=zeros(4,4,totale_tetraedri);
Tipo_tetraedri=zeros(1,totale_tetraedri);

Tetraedri(:,1,1)=[0 ; 0; 0; 0];
Tetraedri(:,2,1)=[1 ; 0; 0; 0];
Tetraedri(:,3,1)=[real(z) ; imag(z); 0; 0];
Tetraedri(:,4,1)=[0 ; 0; 0; -1];
Tipo_tetraedri(1)=1;


Elenco_facce_aperte=zeros(totale_tetraedri*4,2);
Elenco_facce_aperte(1:1+3,:)=[1,1; 1,2; 1,3; 1,4];


tet_creati=1;

while tet_creati<totale_tetraedri

    [faccia,indice_faccia]=prima_faccia(Elenco_facce_aperte);
    Elenco_facce_aperte(indice_faccia,:)=[0,0];
    try
    [Tetraedri(:,:,tet_creati+1), Tipo_tetraedri(tet_creati+1)] = crea_tet_2( Tetraedri(:,:,faccia(1)), Tipo_tetraedri(faccia(1)), faccia(2), prec, a, b, z, w);
    end
    check_nuovo_tetraedro=1;
    ind_tet_controllo=1;
    
    while check_nuovo_tetraedro==1 && ind_tet_controllo<tet_creati+1
        [ris, come]=same_tet( Tetraedri(:,:,tet_creati+1) , Tetraedri(:,:,ind_tet_controllo), prec );
        if ris==1
            check_nuovo_tetraedro=0;
        end
        
% %         PER VEDERE COSA SUCCEDE SE PROCEDO SOLO CON CERTI TETRAEDRI
%         if norm(Tetraedri(:,1,tet_creati+1)-inf)~=0 && norm(Tetraedri(:,2,tet_creati+1)-inf)~=0 && norm(Tetraedri(:,3,tet_creati+1)-inf)~=0 && norm(Tetraedri(:,4,tet_creati+1)-inf)~=0
%         check_nuovo_tetraedro=0;
%         end
        
        
        ind_tet_controllo=ind_tet_controllo+1;
    end
    
    if check_nuovo_tetraedro==1
       tet_creati=tet_creati+1;
       Elenco_facce_aperte(tet_creati*4:tet_creati*4+3,:)=[tet_creati,1; tet_creati,2; tet_creati,3; tet_creati,4];
    end
        
    if mod(tet_creati,1000)==0
    [tet_creati,tempo]
    end

    
end

disegna_vertici_tetraedri

nome=strcat('vertici_t_',num2str(tempo));
savefig(nome);
save(nome, 'Tetraedri','Tipo_tetraedri')


end