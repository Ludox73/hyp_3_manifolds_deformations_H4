index=3;
    fill3(app.UIAxes,vertici_dominio(1,index-2:index)',vertici_dominio(2,index-2:index)',vertici_dominio(3,index-2:index)',[0,0,1])

for index=4:10
    fill3(app.UIAxes,vertici_dominio(1,index-2:index)',vertici_dominio(2,index-2:index)',vertici_dominio(3,index-2:index)',[1,0.1*(index-3),0])
end