function ejercicio_4
  N=100; t0=0; tf=8;
  y=@(x) exp(-0.5*x).*sin(4*x);

  r=[];

  [x,yx]=vector_factory(y,t0,tf,N);


  for k=1:N+1
    dx=(tf-t0)/N;
    dk = der_prim_central(y,x(k),dx);
    r(k)=dk;
  endfor

  [x_ex,dx_ex] = d_exacta(y,t0,tf);

  f= figure (1);
  plot(x,r, 'o-r', 'MarkerSize',5);
  hold on;
  plot(x,yx, 'o-b','MarkerSize', 5);
  plot(x_ex,dx_ex, '-g');
  hold off;
  xlabel('t');
  ylabel('Integral');
  title(sprintf('d exp(-0.5*x).*sin(4*x)/dx, N = %d',N));
  legend('d exp(-0.5*x).*sin(4*x)/dx','exp(-0.5*x).*sin(4*x)','Derivada Exacta', 'Location', 'Northeast');
grid on;

end


function [x,df] = d_exacta(f,t0,tf)
  x = linspace(t0,tf,100);
  y = f(x);
  dx = x(2)-x(1);
  df = diff(y)/dx;
  x = x(1:length(x)-1);
end

function r = der_prim_central(f,p,dx)
  r = (f(p+dx)-f(p-dx))/(2*dx);
end

function r = der_seg_central(f,p,dx)
  r = (f(p-dx) - (2*f(p)) + f(p+dx))/(dx^2);
end

function [t_out,yt_out] = vector_factory(f,t0,tf,N)
   dt=(tf-t0)/N;
   for k=1:(N+1)
    t(k)=dt*(k-1);
    yt(k)=f(t(k));
   endfor
   t_out=t;
   yt_out=yt;
endfunction
