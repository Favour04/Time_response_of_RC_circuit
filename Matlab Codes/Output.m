x = 0:0.01:3.5;
%h1 = plot(x,3.3*ones(size(x)), 'r-');
%hold on
h1 = plot(totalTime(1:5500-1766),totalVoltage(1767:5500), 'k*-','MarkerSize', 1);
hold on
%legend([h1 h2], 'input', 'experiment', 'Location', 'SouthEast')


lenght = size((out.eo_model.time));
start = floor(lenght(1)/2);
ends = floor(lenght(1)*(2.5/3));
t_slice = out.eo_model.time(start:ends);
t_rel = t_slice - t_slice(1);
y = out.eo_model.signals.values(start:ends);
h2 = plot(t_rel,y, 'r--','MarkerSize', 2);
%hold on
%h2 = plot(out.eo_model.time,out.eo_model.signals.values, 'r--');
%legend([h1 h2], 'experiment', 'model (first principles)','Location', 'SouthEast')

%%
%h1 = plot(out.eo_act.time,out.eo_act.signals.values, 'k*-', 'MarkerSize', 2);
%hold on
%h2 = plot(out.eo_model.time,out.eo_model.signals.values, 'r--');
y = out.eo_bb.signals.values(start:ends);
h3 = plot(t_rel,y, 'b--');
xlabel('time (seconds)')
ylabel('voltage (Volts)')
title('RC Circuit Step Response')
legend([h1 h2 h3 ], 'experiment', 'model (first principles)', 'model (black box)', 'Location', 'SouthEast')
axis([0 3.5 0 3.6])