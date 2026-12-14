function String classifyTemp(Int#(32) temp);
    let tier = (temp >= 30) ? "hot" :
               (temp >= 15) ? "mild" : "cold";
    return tier;
endfunction
