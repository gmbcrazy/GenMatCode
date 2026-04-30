function yl2 = AxisLim_Auto(yl)
    span = diff(yl);
    raw = span / 5;
    p = 10^floor(log10(raw));
    s = raw / p;

    stepCandidates = [1 2 5 10];
    step = stepCandidates(find(s <= stepCandidates, 1)) * p;

    yl2 = [floor(yl(1)/step), ceil(yl(2)/step)] * step;
end