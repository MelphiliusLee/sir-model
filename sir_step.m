function [s_next, i_next, r_next] = sir_step(s, i, r, a, b, T)
%SIR_STEP Advance the discrete-time SIR model by one step.
%
%   Model:
%   s_k - s_{k-1} = -b * s_{k-1} * i_{k-1} * T
%   i_k - i_{k-1} =  b * s_{k-1} * i_{k-1} * T - a * i_{k-1} * T
%   r_k - r_{k-1} =                               a * i_{k-1} * T

    s_next = s - b * s * i * T;
    i_next = i + b * s * i * T - a * i * T;
    r_next = r + a * i * T;
end
