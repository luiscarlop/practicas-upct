function contorno(Rx, rdx)
    axisW1 = -5:0.2:5;
    axisW2 = -5:0.2:5;

    i = 1; j = 1;

    for W1 = axisW1
        for W2 = axisW2
            W = [W1; W2];
            J(i, j) = W'*Rx*W - 2*rdx'*W;
            j = j + 1;
        end
        j = 1;
        i = i + 1;
    end

    contour(axisW1, axisW2, J);