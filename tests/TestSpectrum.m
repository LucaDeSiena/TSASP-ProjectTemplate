classdef TestSpectrum < matlab.unittest.TestCase
    % Known-answer tests (Vistnes 4.8): run with  addpath('src'); runtests('tests')
    properties
        n = 512
        dt = 0.1
    end

    methods (TestClassSetup)
        function addSource(tc)
            tc.applyFixture(matlab.unittest.fixtures.PathFixture( ...
                fullfile(fileparts(fileparts(mfilename('fullpath'))), 'src')));
        end
    end

    methods (Test)
        function cosineAmplitude(tc)
            t = (0:tc.n-1)'*tc.dt;
            [~, a] = amplitude_spectrum(2.5*cos(2*pi*20/(tc.n*tc.dt)*t + 0.7), tc.dt);
            tc.verifyEqual(a(21), 2.5, 'AbsTol', 1e-12);
            tc.verifyLessThan(max(a([1:20, 22:end])), 1e-12);
        end

        function meanValue(tc)
            [~, a] = amplitude_spectrum(3*ones(tc.n, 1), tc.dt);
            tc.verifyEqual(a(1), 3, 'AbsTol', 1e-12);
        end

        function frequencyAxis(tc)
            [f, ~] = amplitude_spectrum(zeros(tc.n, 1), tc.dt);
            tc.verifyEqual(numel(f), tc.n/2 + 1);
            tc.verifyEqual(f(end), 1/(2*tc.dt), 'AbsTol', 1e-12);
        end

        function parseval(tc)
            x = sin((0:tc.n-1)'.^1.3);
            [~, a] = amplitude_spectrum(x, tc.dt);
            tc.verifyEqual(a(1)^2 + sum(a(2:end-1).^2)/2 + a(end)^2, sum(x.^2)/tc.n, 'AbsTol', 1e-12);
        end
    end
end
