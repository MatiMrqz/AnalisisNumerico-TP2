function ejercicio_1
  format long;
  f = @(x) sin(x);
  p = pi/10;
  der_x = cos(p);
  df = @(x) cos(x);
  data=[];
  err=[];

   for k=1:5
    dx = 0.1^k;

    ##DESCOMENTAR METODO A UTILIZAR!!!
    #r = der_prim_delante(f,p,dx);
    #r = der_prim_central(f,p,dx);
    r = der_seg_central(f,p,dx);

    data = [data; [dx r der_x (der_x-r)]];
    err = [err; [log10(dx) log10(der_x-r)]];

   endfor
     ## Calculo de pendiente por cada dt
   for k=2:rows(err)
     p = (abs(err(k,2)) - abs(err((k-1),2))) / (abs(err(k,1)) - abs(err((k-1),1)));
     err(k,3) = p;
   endfor

   # Render de tablas y titulos
   f = figure ("Name","Trabajo Practico N2");
   columns = {"dx","DerAlgo","Deriv Exacta","Error"};
   txt_title = uicontrol('Style', 'text','unit','normalized', 'Position', [0 0.94 1 0.06], 'String', "Ejercicio N1 - Derivada de sin(wt) en un punto p=π/10 \n Calculo mediante 2 puntos, 3 puntos y derivada segunda.");
   t=uitable(f,'Data',data,'ColumnName',columns,'unit','normalized','Position',[0 0.66 1 0.28]);
   txt_title = uicontrol('Style', 'text','unit','normalized', 'Position', [0 0.61 1 0.05], 'String', "Error con im \n Cálculo de la Pendiente:");
   er_t = uitable(f,'Data',err,'ColumnName',{"log(dx)","log(Error)","pendiente"},'unit','normalized','Position',[0 0.33 1 0.28]);

end


function r = der_prim_delante(f,p,dx)
  r = (f(p+dx)-f(p))/dx;
end

function r = der_prim_central(f,p,dx)
  r = (f(p+dx)-f(p-dx))/(2*dx);
end

function r = der_seg_central(f,p,dx)
  r = (f(p-dx) - (2*f(p)) + f(p+dx))/(dx^2);
end
