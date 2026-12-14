function v = Vec2(x, y)
    v = tlist(["vec2", "x", "y"], x, y);
endfunction

function out = %vec2_a_vec2(a, b)
    out = Vec2(a.x + b.x, a.y + b.y);
endfunction

sumVec = Vec2(1, 2) + Vec2(3, 4);
disp([sumVec.x, sumVec.y]); // 4  6
