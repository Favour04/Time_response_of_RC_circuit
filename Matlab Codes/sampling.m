pre = 95; %Prescalar
f_tc = 96 * 10^6;
period = 4294967295;

f = f_tc/((pre+1)*(period+1));
sampling_t = 1/f;