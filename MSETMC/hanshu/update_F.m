function [F] = update_F(X,Z,F,num_view)
for v = 1:num_view
    F{v} = X{v}*Z{v}';
end

