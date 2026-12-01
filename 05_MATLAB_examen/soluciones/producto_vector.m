function p = producto_vector(v)
% PRODUCTO_VECTOR  Producto de todos los elementos de v (equivale a prod(v)).
% Ejemplo de funcion propia: va en su propio fichero con el mismo nombre.
p = 1;
for k = 1:length(v)
    p = p * v(k);
end
end
