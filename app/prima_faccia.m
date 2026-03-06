function [faccia,ind_faccia] = prima_faccia(Elenco_facce)
%PRIMA_FACCIA Summary of this function goes here
%   Detailed explanation goes here
ind_faccia=1;

while Elenco_facce(ind_faccia,:)==[0,0]
    ind_faccia=ind_faccia+1;
end

faccia=Elenco_facce(ind_faccia,:);

end

