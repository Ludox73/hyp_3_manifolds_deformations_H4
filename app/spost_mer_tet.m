function T = spost_mer_tet(Tet,prec, a, b, z, w)
%SPOST_MER_TET Attenzione che il Tetraedro sia in forma standard
    T=crea_tet_2( Tet, 1, 2, prec, a, b, z, w);
    T=crea_tet_2( T, 2, 1, prec, a, b, z, w);


end

