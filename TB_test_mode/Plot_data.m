clc
clear all
close all
N = 16;




%for i 1:size(DataDec)
%    if DataDec(i) = 0

for i = 1:4
    switch (i)
        case 1
            T = readtable('sim_output_NO_MOP.txt', 'ReadVariableNames', false,'Format','%s');
            lim = [7 20.3];
            tit = 'No Mop';
        case 2
            T = readtable('sim_output_chirp_up.txt', 'ReadVariableNames', false,'Format','%s');
            lim = [7 16];
            tit = 'Chirp up';
        case 3
            T = readtable('sim_output_b5.txt', 'ReadVariableNames', false,'Format','%s');
            lim = [7.3 10.3];
            tit = 'Barker5';
        case 4
            T = readtable('sim_output_cw.txt', 'ReadVariableNames', false,'Format','%s');
            lim = [7 12];
            tit = 'Continuous Wave';
    end

    DataBin = cell2mat(table2array(T));
    DataBin (1, :) = '0000000000000000';
    DataDec = bin2dec(DataBin);
    DataDec(DataDec >= 2^(N-1)) = DataDec(DataDec >= 2^(N-1)) - 2^N;
    
    lenght = size(DataDec);
    x = linspace (0, lenght(1,1)/100,lenght(1,1));
    figure (i)
    plot(x,DataDec)
    xlim(lim);
    title (tit);
    xlabel ("Time (\mus)");

    Fs = 100000;                 
    n = length(DataDec);        
    Y = fft(DataDec);          
    P = abs(Y/n);            


    figure (i+4)
    f = linspace(0, Fs, n);
    plot(f, abs(Y)/n)
    xlim([0 Fs])
    title (tit,"FFT");
    xlabel ("Frequency (Hz)");
    
end



