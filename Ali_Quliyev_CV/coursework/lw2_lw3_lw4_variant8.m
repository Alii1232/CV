% Variant 8 coursework plot exports for Ali Quliyev's CV portfolio.
% Generated from the supplied VILNIUS TECH Script Programming lab sheets.
% Run in MATLAB with this file's folder as the current folder.
clear; close all; clc;
outDir = fullfile(fileparts(mfilename('fullpath')), 'figures');
if ~exist(outDir, 'dir'), mkdir(outDir); end

%% Laboratory Work 2: signal required by LW3 complementary task
rng(8, 'twister');                         % fixed seed for reproducible noise
t = 0:0.002:1.2;
A = 5; f = 6; sigma = 1.5; U1 = 3; U2 = 2;
signal = A .* sin(2*pi*f.*t) + 0.5*A .* cos(4*pi*f.*t);
noise = sigma .* randn(size(t));
original = signal + noise;
filtered = original;
filtered(abs(filtered) < U2) = 0;
selected = original(original > U1);
filteredNonzero = filtered(filtered ~= 0);
fprintf('LW2 variant 8: samples above U1 = %d; filtered min/max = %.3f / %.3f V\n', ...
    numel(selected), min(filteredNonzero), max(filteredNonzero));

fig = figure('Color','w','Position',[100 100 1100 750]);
tiledlayout(2,1,'TileSpacing','compact','Padding','compact');
nexttile;
plot(t, original, '-.', 'Color',[0.10 0.35 0.75], 'LineWidth',1.15); hold on;
plot(t, filtered, '-', 'Color',[0.10 0.60 0.32], 'LineWidth',1.35);
yline(U1, 'r-', 'U_1 = 3 V', 'LineWidth',1.5);
yline(U2, '--', 'U_2 = 2 V', 'Color',[0.05 0.32 0.85], 'LineWidth',1.2);
yline(-U2, '--', '-U_2 = -2 V', 'Color',[0.05 0.32 0.85], 'LineWidth',1.2);
grid on; xlim([t(1) t(end)]); xlabel('Time t (s)'); ylabel('Voltage (V)');
title('LW2 / LW3: Noisy and filtered signal');
legend('Original signal','Filtered signal','U_1 threshold','U_2 thresholds','Location','southwest');
nexttile;
plot(t, original, '-.', 'Color',[0.65 0.65 0.65], 'LineWidth',0.8); hold on;
stem(t(original > U1), selected, 'Marker','o','MarkerSize',3,'Color',[0.85 0.18 0.16], 'LineWidth',0.8);
[minFiltered, minIndex] = min(filtered);
plot(t(minIndex), minFiltered, 'ko','MarkerFaceColor','k','MarkerSize',7);
yline(U1, 'r-', 'U_1 = 3 V', 'LineWidth',1.2);
grid on; xlim([t(1) t(end)]); xlabel('Time t (s)'); ylabel('Voltage (V)');
title(sprintf('Original samples above U_1 (count = %d); minimum filtered value marked', numel(selected)));
legend('Original signal','Selected samples: original > U_1','Minimum filtered value','U_1 threshold','Location','southwest');
exportgraphics(fig, fullfile(outDir,'lw2-lw3-signal.png'),'Resolution',180);

%% Laboratory Work 3 mandatory task: 2D functions
x = pi:0.2:3*pi;
f1 = x.^3 + tan(x);
fig = figure('Color','w','Position',[100 100 1100 650]);
plot(x,f1,'o-','Color',[0.10 0.35 0.75],'LineWidth',1.5,'MarkerSize',4);
grid on; xlim([pi 3*pi]); xlabel('x'); ylabel('f_1(x)');
title('LW3 variant 8: f_1(x) = x^3 + tan(x)');
exportgraphics(fig, fullfile(outDir,'lw3-function-f1.png'),'Resolution',180);

f2 = exp(x);
f3 = exp(x./3);
f4 = exp(x./5);                              % interpreted from the supplied sheet
fig = figure('Color','w','Position',[100 100 1100 650]);
plot(x,f2,'o-','Color',[0.10 0.35 0.75],'LineWidth',1.5,'MarkerSize',4); hold on;
plot(x,f3,'s--','Color',[0.85 0.25 0.18],'LineWidth',1.5,'MarkerSize',4);
plot(x,f4,'d-.','Color',[0.10 0.58 0.32],'LineWidth',1.5,'MarkerSize',4);
grid on; xlim([pi 3*pi]); xlabel('x'); ylabel('f(x)');
title('LW3 variant 8: exponential functions');
legend('f_2(x) = e^x','f_3(x) = e^{x/3}','f_4(x) = e^{x/5}','Location','northwest');
exportgraphics(fig, fullfile(outDir,'lw3-functions-f2-f4.png'),'Resolution',180);

% LW3 specialized plots: example marks only (not real student results).
marks = [8 7 9 6 10 8 7; 6 9 7 8 7 10 8; 9 8 10 9 8 7 9; 7 6 8 10 9 8 10];
examNames = {'Exam 1','Exam 2','Exam 3','Exam 4','Exam 5','Exam 6','Exam 7'};
studentNames = {'Student 1','Student 2','Student 3','Student 4'};
fig = figure('Color','w','Position',[100 100 1100 650]);
bar(marks'); grid on; ylim([0 11]);
xlabel('Exam'); ylabel('Mark (1-10)'); title('LW3: Example marks by exam and student');
xticks(1:7); xticklabels(examNames); legend(studentNames,'Location','northwest');
exportgraphics(fig, fullfile(outDir,'lw3-sample-exam-marks.png'),'Resolution',180);
fig = figure('Color','w','Position',[100 100 1000 620]);
bar(sum(marks,2)); grid on; ylim([0 77]);
xlabel('Student'); ylabel('Total marks'); title('LW3: Example total marks across seven exams');
xticks(1:4); xticklabels(studentNames);
exportgraphics(fig, fullfile(outDir,'lw3-sample-total-marks.png'),'Resolution',180);

%% Laboratory Work 4 mandatory task: 3D surfaces
[X,Y] = meshgrid(-2:0.04:2, -2:0.04:2);
Z = sin(abs(X+Y)./20) .* exp(-abs(X+Y));
fig = figure('Color','w','Position',[100 100 900 720]);
surf(X,Y,Z,'EdgeColor','none'); shading interp; colormap turbo; colorbar;
view(45,30); axis tight; grid on;
xlabel('x'); ylabel('y'); zlabel('f(x,y)');
title('LW4 variant 8: sin(|x+y|/20) e^{-|x+y|}');
exportgraphics(fig, fullfile(outDir,'lw4-surface-a.png'),'Resolution',180);

r = 0:0.04:3; theta = 0:pi/60:2*pi;
[TH,R] = meshgrid(theta,r);
X = R.*cos(TH); Y = R.*sin(TH); Z = 1 - 2*X.^2 - 3*Y.^2;
fig = figure('Color','w','Position',[100 100 900 720]);
surf(X,Y,Z,'EdgeColor','none'); shading interp; colormap parula; colorbar;
view(45,30); axis tight; grid on;
xlabel('x = r cos(\theta)'); ylabel('y = r sin(\theta)'); zlabel('f(x,y)');
title('LW4 variant 8: f(x,y) = 1 - 2x^2 - 3y^2');
exportgraphics(fig, fullfile(outDir,'lw4-surface-b.png'),'Resolution',180);

%% Laboratory Work 4 complementary task: z = 1 - (x^2 + y^2)
[X,Y] = meshgrid(-2:0.04:2, -2:0.04:2);
Z = 1 - (X.^2 + Y.^2);
fig = figure('Color','w','Position',[100 100 900 720]);
surf(X,Y,Z,'EdgeColor','none'); shading interp; colormap parula;
camlight headlight; lighting gouraud; view(45,30); axis tight; grid on;
xlabel('x'); ylabel('y'); zlabel('z'); title('LW4 complementary: surface with lighting');
exportgraphics(fig, fullfile(outDir,'lw4-complementary-light.png'),'Resolution',180);

fig = figure('Color','w','Position',[100 100 900 720]);
contour(X,Y,Z,18,'LineWidth',1.2); axis equal tight; grid on; colorbar;
xlabel('x'); ylabel('y'); title('LW4 complementary: contour plot');
exportgraphics(fig, fullfile(outDir,'lw4-complementary-contour.png'),'Resolution',180);

fig = figure('Color','w','Position',[100 100 900 720]);
h = surf(X,Y,Z,'EdgeColor','none'); h.FaceAlpha = 0.55; shading interp;
colormap turbo; colorbar; view(45,30); axis tight; grid on;
xlabel('x'); ylabel('y'); zlabel('z'); title('LW4 complementary: semitransparent surface');
exportgraphics(fig, fullfile(outDir,'lw4-complementary-transparent.png'),'Resolution',180);

close all;
