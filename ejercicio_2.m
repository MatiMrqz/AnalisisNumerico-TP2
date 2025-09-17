function ejercicio_2
  N=200; t0=0; tf=2*pi;
  y=@(x) cos(x);
  r0=-sin(t0);
  r=[];
  r2=[];
  dx=(tf-t0)/N;

  [x,yx]=vector_factory(y,t0,tf,N);


  for k=1:N+1
    dk = der_prim_central(y,x(k),dx);
    r(k)=dk;
  endfor

  for k=1:N+1
    dk = der_seg_central(y,x(k),dx);
    r2(k)=dk;
  endfor

  f= figure (1);
  plot(x,r, 'o-r', 'MarkerSize',5);
  hold on;
  plot(x,yx, 'o-b','MarkerSize', 5);
  plot(x,r2, 'o-g','MarkerSize', 5);
  hold off;
  xlabel('t');
  ylabel('Integral');
  title(sprintf('d cos(x)/dx, N = %d',N));
  legend('d cos(x)/dx','cos(x)','d2 cos(x)/dx2', 'Location', 'Northeast');
  grid on;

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
