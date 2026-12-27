% Make every figure and number of the paper from the data.
% Writes figures/spectrum_matlab.png and results/results_matlab.txt. The results file starts
% with the code version and the parameters (Vistnes 4.9).
% Run from the repository root with  run('scripts/make_figures.m')
root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

% ---- parameters: every value that changes a result is set here --------------
dataFile = fullfile(root, 'data', 'example_series.csv');
nPeaks = 2;

[status, version] = system(['git -C "' root '" describe --always --dirty --tags']);
if status ~= 0, version = 'not a git repository'; end
d = readmatrix(dataFile, 'NumHeaderLines', 1);
t = d(:, 1); x = d(:, 2);
dt = t(2) - t(1);
[f, a] = amplitude_spectrum(x - mean(x), dt);
[~, o] = sort(a, 'descend');
peaks = sort(o(1:nPeaks));

if ~exist(fullfile(root, 'results'), 'dir'), mkdir(fullfile(root, 'results')); end
fid = fopen(fullfile(root, 'results', 'results_matlab.txt'), 'w');
fprintf(fid, 'code version: %s\n', strtrim(version));
fprintf(fid, 'run: %s UTC, MATLAB %s\n', string(datetime('now', 'TimeZone', 'UTC', 'Format', 'yyyy-MM-dd HH:mm')), version_());
fprintf(fid, 'parameters: DATA_FILE = example_series.csv, N_PEAKS = %d\n', nPeaks);
for k = peaks'
    fprintf(fid, 'peak: period %.2f, amplitude %.3f\n', 1/f(k), a(k));
end
fclose(fid);

if ~exist(fullfile(root, 'figures'), 'dir'), mkdir(fullfile(root, 'figures')); end
fig = figure('Visible', 'off', 'Position', [100 100 700 350]);
plot(f, a, 'k'); xlabel('frequency (cycles per time unit)'); ylabel('amplitude')
exportgraphics(fig, fullfile(root, 'figures', 'spectrum_matlab.png'), 'Resolution', 200);
type(fullfile(root, 'results', 'results_matlab.txt'))

function v = version_()
v = version('-release');
end
