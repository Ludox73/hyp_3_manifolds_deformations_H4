n=zeros(100,1);
for ind=1:100
F=zeros(20,20);
for ind1=1:20
for ind2=1:20
F(ind1,ind2)=M(ind,ind1,ind2);
end
end
nuovo=min(F);
n(ind)=min(nuovo);
end