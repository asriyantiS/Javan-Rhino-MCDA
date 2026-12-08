%% Javan Rhinoceros (Rhinoceros sondaicus) Conservation Site MCDA/AHP
% 1. Two objective-specific models:
%    - Model 1: Near-Term Managed-Breeding & Quarantine Facility (4 candidates)
%    - Model 2: Long-Term Geographically Independent Wild Population (3 candidates)
%    - Ujung Kulon NP (UKNP) as an in situ reference benchmark.
% 2. Six evaluation criteria, including C6: Anti-Poaching & Site Security.
% 3. AHP pairwise comparisons using Saaty's 1-9 scale and Geometric Mean
%    Aggregation.
% 4. Monte Carlo analysis using additive score noise, Dirichlet weight
%    sampling, and correlated errors (rho = 0.85) for UKNP and Mount Honje
%    under C2 and C3.
% 5. Publication-quality outputs: 300-DPI PNG, vector PDF, and Excel workbook.

clear; clc; close all;

%% 1. Define Sites, Benchmark, and 6 Evaluation Criteria
cand_sites = {
    'Mount Honje / JRSCA (Banten)', ...
    'Mount Halimun-Salak NP (Banten/West Java)', ...
    'Cikepuh Wildlife Reserve (West Java)', ...
    'Alas Purwo NP (East Java)'
};
short_cand = {'Mount Honje / JRSCA', 'Mount Halimun-Salak NP', 'Cikepuh WR', 'Alas Purwo NP'};
uknp_name = 'Ujung Kulon NP (In Situ Benchmark)';

criteria = {
    'C1: Habitat & Forage Quality', ...
    'C2: Geophysical & Tsunami Safety', ...
    'C3: Biological & Disease Security', ...
    'C4: Translocation Safety', ...
    'C5: Social & Community Support', ...
    'C6: Anti-Poaching & Site Security'
};
n_crit = length(criteria);

%% 2. Expert-Elicited Saaty (1-9) Pairwise Matrices (Geometric Mean Aggregation)
% Replace these 3 illustrative expert matrices per model with your panel's actual Saaty ratings.

% --- MODEL 1 PANEL: Managed-Breeding & Quarantine Objective ---
E1_M1 = [
    1,   3,   1,   2,   4,   3;
    1/3, 1,   1/2, 1/2, 2,   1;
    1,   2,   1,   2,   4,   3;
    1/2, 2,   1/2, 1,   3,   2;
    1/4, 1/2, 1/4, 1/3, 1,   1/2;
    1/3, 1,   1/3, 1/2, 2,   1
];
E2_M1 = [
    1,   2,   1,   1,   3,   2;
    1/2, 1,   1/2, 1/2, 2,   1;
    1,   2,   1,   2,   3,   2;
    1,   2,   1/2, 1,   3,   2;
    1/3, 1/2, 1/3, 1/3, 1,   1;
    1/2, 1,   1/2, 1/2, 1,   1
];
E3_M1 = [
    1,   3,   2,   2,   5,   3;
    1/3, 1,   1/2, 1,   2,   1;
    1/2, 2,   1,   2,   4,   2;
    1/2, 1,   1/2, 1,   3,   2;
    1/5, 1/2, 1/4, 1/3, 1,   1/2;
    1/3, 1,   1/2, 1/2, 2,   1
];
A_Model1 = (E1_M1 .* E2_M1 .* E3_M1).^(1/3);
[w_M1, lmax_M1, CI_M1, CR_M1] = compute_ahp_weights(A_Model1);

% --- MODEL 2 PANEL: Geographically Independent Wild Population Objective ---
E1_M2 = [
    1,   1,   2,   4,   3,   2;
    1,   1,   2,   4,   3,   2;
    1/2, 1/2, 1,   3,   2,   1;
    1/4, 1/4, 1/3, 1,   1/2, 1/3;
    1/3, 1/3, 1/2, 2,   1,   1/2;
    1/2, 1/2, 1,   3,   2,   1
];
E2_M2 = [
    1,   2,   2,   5,   3,   2;
    1/2, 1,   2,   4,   3,   1;
    1/2, 1/2, 1,   3,   2,   1;
    1/5, 1/4, 1/3, 1,   1/2, 1/3;
    1/3, 1/3, 1/2, 2,   1,   1/2;
    1/2, 1,   1,   3,   2,   1
];
E3_M2 = [
    1,   1,   3,   4,   3,   1;
    1,   1,   2,   5,   3,   2;
    1/3, 1/2, 1,   3,   2,   1;
    1/4, 1/5, 1/3, 1,   1/2, 1/3;
    1/3, 1/3, 1/2, 2,   1,   1/2;
    1,   1/2, 1,   3,   2,   1
];
A_Model2 = (E1_M2 .* E2_M2 .* E3_M2).^(1/3);
[w_M2, lmax_M2, CI_M2, CR_M2] = compute_ahp_weights(A_Model2);

%% 3. Standardized Site Sub-Scores (0-10 Scale)
% Columns: [C1_Hab, C2_Tsu, C3_Bio, C4_Trn, C5_Soc, C6_Sec]
scores_candidates = [
    8.0,  7.5,  7.5,  8.5,  5.5,  8.0;  % 1. Mount Honje / JRSCA
    6.0,  9.5,  6.5,  6.0,  4.0,  6.5;  % 2. Mount Halimun-Salak NP
    6.5,  4.5,  5.0,  7.0,  6.0,  5.5;  % 3. Cikepuh WR
    3.5,  3.5,  3.0,  2.0,  5.0,  6.0   % 4. Alas Purwo NP
];

scores_uknp = [8.5, 3.0, 4.0, 10.0, 6.5, 5.5];

%% 4. Compute Baseline Scores & Rankings for Both Models
% --- Model 1: All 4 Candidates ---
S_M1 = scores_candidates * w_M1;
S_uknp_M1 = scores_uknp * w_M1;
[~, sort_M1] = sort(S_M1, 'descend');
ranks_M1 = zeros(4, 1);
ranks_M1(sort_M1) = 1:4;

w_eq = ones(n_crit, 1) / n_crit;
S_M1_eq = scores_candidates * w_eq;
[~, sort_M1_eq] = sort(S_M1_eq, 'descend');
ranks_M1_eq = zeros(4, 1);
ranks_M1_eq(sort_M1_eq) = 1:4;

% --- Model 2: Independent Wild Release (Excludes Row 1: Mount Honje/JRSCA) ---
indep_idx = 2:4;
cand_indep = cand_sites(indep_idx);
short_indep = short_cand(indep_idx);
scores_indep = scores_candidates(indep_idx, :);

S_M2 = scores_indep * w_M2;
S_uknp_M2 = scores_uknp * w_M2;
[~, sort_M2] = sort(S_M2, 'descend');
ranks_M2 = zeros(3, 1);
ranks_M2(sort_M2) = 1:3;

S_M2_eq = scores_indep * w_eq;
[~, sort_M2_eq] = sort(S_M2_eq, 'descend');
ranks_M2_eq = zeros(3, 1);
ranks_M2_eq(sort_M2_eq) = 1:3;

%% 5. 1D & 2D Sensitivity Analysis
w_H_sweep = linspace(0.15, 0.85, 701);
sweep_M1 = zeros(4, length(w_H_sweep));
sweep_M2 = zeros(3, length(w_H_sweep));

for k = 1:length(w_H_sweep)
    wh = w_H_sweep(k);
    w1_vec = [wh; w_M1(2:end) * ((1 - wh) / sum(w_M1(2:end)))];
    w2_vec = [wh; w_M2(2:end) * ((1 - wh) / sum(w_M2(2:end)))];
    sweep_M1(:, k) = scores_candidates * w1_vec;
    sweep_M2(:, k) = scores_indep * w2_vec;
end

grid_n = 400;
w_H_grid = linspace(0.10, 0.80, grid_n);
w_T_grid = linspace(0.05, 0.75, grid_n);
[WH, WT] = meshgrid(w_H_grid, w_T_grid);
winner_map_M1 = nan(grid_n, grid_n);
rem_M1_base = w_M1(3:end) / sum(w_M1(3:end));

for r = 1:grid_n
    for c = 1:grid_n
        rem_b = 1.0 - (WH(r, c) + WT(r, c));
        if rem_b >= 0.04 - 1e-12
            w_v = [WH(r, c); WT(r, c); rem_b * rem_M1_base];
            [~, win_id] = max(scores_candidates * w_v);
            winner_map_M1(r, c) = win_id;
        end
    end
end
valid_nodes = sum(~isnan(winner_map_M1(:)));
pct_2D_Honje   = sum(winner_map_M1(:) == 1) / valid_nodes * 100;
pct_2D_Halimun = sum(winner_map_M1(:) == 2) / valid_nodes * 100;
pct_2D_Cikepuh = sum(winner_map_M1(:) == 3) / valid_nodes * 100;

%% 6. Upgraded Monte Carlo Uncertainty Simulation
rng(2026, 'twister');
N_mc = 10000;
add_noise_base = 1.0;
dirichlet_conc = 50.0;
rho_corr       = 0.85;

[mc_M1_scores, mc_M1_ranks, mc_uknp_M1] = run_upgraded_mc( ...
    scores_candidates, scores_uknp, w_M1, add_noise_base, dirichlet_conc, rho_corr, N_mc, true);

[mc_M2_scores, mc_M2_ranks, mc_uknp_M2] = run_upgraded_mc( ...
    scores_indep, scores_uknp, w_M2, add_noise_base, dirichlet_conc, 0.0, N_mc, false);

noise_grid = 0.0:0.1:2.0;
N_stress = 5000;
prob_M1_Honje_top1   = zeros(size(noise_grid));
prob_M2_Halimun_top1 = zeros(size(noise_grid));

for idx_n = 1:length(noise_grid)
    nl = noise_grid(idx_n);
    [~, r1_tmp, ~] = run_upgraded_mc(scores_candidates, scores_uknp, w_M1, nl, dirichlet_conc, rho_corr, N_stress, true);
    [~, r2_tmp, ~] = run_upgraded_mc(scores_indep, scores_uknp, w_M2, nl, dirichlet_conc, 0.0, N_stress, false);
    prob_M1_Honje_top1(idx_n)   = mean(r1_tmp(1, :) == 1) * 100;
    prob_M2_Halimun_top1(idx_n) = mean(r2_tmp(1, :) == 1) * 100;
end

%% 7. Illustrative Post-Tsunami Stress Scenarios (Model 1)
scores_scenA = scores_candidates;
scores_scenA(1, [1, 3, 4]) = [5.0, 5.0, 6.0];
scores_scenA(3, [1, 3, 4]) = [3.0, 2.5, 4.0];
scores_scenA(4, [1, 3, 4]) = [1.5, 1.5, 1.0];

scores_scenB = scores_scenA;
scores_scenB(1, [1, 3, 4]) = [7.5, 7.0, 7.5];

S_scenA_M1 = scores_scenA * w_M1;
S_scenB_M1 = scores_scenB * w_M1;

[mc_scenA, ~, ~] = run_upgraded_mc(scores_scenA, scores_uknp, w_M1, 1.0, dirichlet_conc, rho_corr, 5000, true);
[mc_scenB, ~, ~] = run_upgraded_mc(scores_scenB, scores_uknp, w_M1, 1.0, dirichlet_conc, rho_corr, 5000, true);

%% 8. Console Output Summary
fprintf('=================================================================================\n');
fprintf('  REVISED JAVAN RHINO MCDA/AHP ANALYSIS (TWO OBJECTIVE-SPECIFIC MODELS)\n');
fprintf('=================================================================================\n\n');

fprintf('1. EMPIRICAL AHP WEIGHTS (GEOMETRIC MEAN OF EXPERT SAATY MATRICES)\n');
fprintf('---------------------------------------------------------------------------------\n');
fprintf('%-34s | %12s | %12s\n', 'Criterion', 'Model 1 (%)', 'Model 2 (%)');
fprintf('---------------------------------------------------------------------------------\n');
for c = 1:n_crit
    fprintf('%-34s | %11.2f%% | %11.2f%%\n', criteria{c}, w_M1(c) * 100, w_M2(c) * 100);
end
fprintf('---------------------------------------------------------------------------------\n');
fprintf('Model 1 (Managed Breeding)   : Lambda_max = %.4f | CI = %.4f | CR = %.4f\n', lmax_M1, CI_M1, CR_M1);
fprintf('Model 2 (Independent Wild)   : Lambda_max = %.4f | CI = %.4f | CR = %.4f\n\n', lmax_M2, CI_M2, CR_M2);

fprintf('2. MODEL 1 RANKINGS: NEAR-TERM MANAGED BREEDING & QUARANTINE FACILITY\n');
fprintf('---------------------------------------------------------------------------------\n');
for idx = sort_M1'
    fprintf('Rank #%d | %-40s | Score: %.2f (EqualWt: %.2f) | MC Mean: %.2f [%.2f-%.2f]\n', ...
        ranks_M1(idx), cand_sites{idx}, S_M1(idx), S_M1_eq(idx), ...
        mean(mc_M1_scores(idx, :)), prctile(mc_M1_scores(idx, :), 2.5), prctile(mc_M1_scores(idx, :), 97.5));
end
fprintf('Ref.    | %-40s | Score: %.2f (In Situ Benchmark Only)\n\n', uknp_name, S_uknp_M1);

fprintf('3. MODEL 2 RANKINGS: LONG-TERM INDEPENDENT WILD POPULATION (HONJE EXCLUDED)\n');
fprintf('---------------------------------------------------------------------------------\n');
for idx = sort_M2'
    fprintf('Rank #%d | %-40s | Score: %.2f (EqualWt: %.2f) | MC Mean: %.2f [%.2f-%.2f]\n', ...
        ranks_M2(idx), cand_indep{idx}, S_M2(idx), S_M2_eq(idx), ...
        mean(mc_M2_scores(idx, :)), prctile(mc_M2_scores(idx, :), 2.5), prctile(mc_M2_scores(idx, :), 97.5));
end
fprintf('Ref.    | %-40s | Score: %.2f (In Situ Benchmark Only)\n\n', uknp_name, S_uknp_M2);

%% 9. Export Structured Excel Workbook
xlsx_file = 'Javan_Rhino_MCDA_Revised_Results.xlsx';
if exist(xlsx_file, 'file')
    delete(xlsx_file);
end

T_w = table(criteria', round(w_M1 * 100, 2), round(w_M2 * 100, 2), ...
'VariableNames', {'Criterion', 'Model1_ManagedBreeding_Pct', 'Model2_IndependentWild_Pct'});
writetable(T_w, xlsx_file, 'Sheet', '1_AHP_Weights');
T_m1 = table(ranks_M1(sort_M1), cand_sites(sort_M1)', round(S_M1(sort_M1), 2), round(S_M1_eq(sort_M1), 2), ...
round(mean(mc_M1_scores(sort_M1, :), 2), 2), round(prctile(mc_M1_scores(sort_M1, :), 2.5, 2), 2), ...
round(prctile(mc_M1_scores(sort_M1, :), 97.5, 2), 2), ...
'VariableNames', {'Rank', 'Candidate_Site', 'Weighted_Score', 'Equal_Weight_Score', 'MC_Mean', 'MC_PI_Low', 'MC_PI_High'});
writetable(T_m1, xlsx_file, 'Sheet', '2_Model1_ManagedBreeding');
T_m2 = table(ranks_M2(sort_M2), cand_indep(sort_M2)', round(S_M2(sort_M2), 2), round(S_M2_eq(sort_M2), 2), ...
round(mean(mc_M2_scores(sort_M2, :), 2), 2), round(prctile(mc_M2_scores(sort_M2, :), 2.5, 2), 2), ...
round(prctile(mc_M2_scores(sort_M2, :), 97.5, 2), 2), ...
'VariableNames', {'Rank', 'Candidate_Site', 'Weighted_Score', 'Equal_Weight_Score', 'MC_Mean', 'MC_PI_Low', 'MC_PI_High'});
writetable(T_m2, xlsx_file, 'Sheet', '3_Model2_IndependentWild');
% --- FIGURE 2: Side-by-Side Comparison of Model 1 & Model 2 Weighted Scores ---
fig1 = figure('Units', 'pixels', 'Position', [80, 80, 1180, 500], 'Color', 'w');
colors_6 = [0.18, 0.55, 0.34; 0.12, 0.47, 0.71; 0.58, 0.40, 0.74; 0.90, 0.62, 0.00; 0.84, 0.37, 0.00; 0.30, 0.30, 0.35];

ax1a = subplot(1, 2, 1);
ax1a.Toolbar.Visible = 'off';
hold(ax1a, 'on');
contrib_M1 = scores_candidates(sort_M1, :) .* w_M1';
b1 = barh(ax1a, contrib_M1, 'stacked', 'BarWidth', 0.52);
for c = 1:n_crit
    b1(c).FaceColor = colors_6(c, :);
    b1(c).EdgeColor = 'none';
end
h_uk1 = xline(ax1a, S_uknp_M1, '--r', 'LineWidth', 1.8);
text(ax1a, S_uknp_M1, 0.28, sprintf('%.2f', S_uknp_M1), 'Color', [0.80, 0.00, 0.00], ...
    'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom', 'FontWeight', 'bold', 'FontSize', 8.5);
set(ax1a, 'YDir', 'reverse', 'YTick', 1:4, 'YTickLabel', short_cand(sort_M1), 'FontWeight', 'bold', 'FontSize', 9.5);
xlim(ax1a, [0, 9.8]);
ylim(ax1a, [0.15, 4.65]);
grid(ax1a, 'on');
xlabel(ax1a, 'Composite Score (Max = 10.00)', 'FontWeight', 'bold');
title(ax1a, 'A. Model 1: Managed-Breeding & Quarantine', 'FontSize', 11, 'FontWeight', 'bold');
for i = 1:4
    text(ax1a, S_M1(sort_M1(i)) + 0.15, i, sprintf('%.2f (#%d)', S_M1(sort_M1(i)), i), ...
        'VerticalAlignment', 'middle', 'FontWeight', 'bold', 'FontSize', 9);
end

ax1b = subplot(1, 2, 2);
ax1b.Toolbar.Visible = 'off';
hold(ax1b, 'on');
contrib_M2 = scores_indep(sort_M2, :) .* w_M2';
b2 = barh(ax1b, contrib_M2, 'stacked', 'BarWidth', 0.44);
for c = 1:n_crit
    b2(c).FaceColor = colors_6(c, :);
    b2(c).EdgeColor = 'none';
end
h_uk2 = xline(ax1b, S_uknp_M2, '--r', 'LineWidth', 1.8);
text(ax1b, S_uknp_M2, 0.28, sprintf('%.2f', S_uknp_M2), 'Color', [0.80, 0.00, 0.00], ...
    'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom', 'FontWeight', 'bold', 'FontSize', 8.5);
set(ax1b, 'YDir', 'reverse', 'YTick', 1:3, 'YTickLabel', short_indep(sort_M2), 'FontWeight', 'bold', 'FontSize', 9.5);
xlim(ax1b, [0, 9.8]);
ylim(ax1b, [0.15, 3.65]);
grid(ax1b, 'on');
xlabel(ax1b, 'Composite Score (Max = 10.00)', 'FontWeight', 'bold');
title(ax1b, 'B. Model 2: Independent Wild Population (Honje Excluded)', 'FontSize', 11, 'FontWeight', 'bold');
for i = 1:3
    text(ax1b, S_M2(sort_M2(i)) + 0.15, i, sprintf('%.2f (#%d)', S_M2(sort_M2(i)), i), ...
        'VerticalAlignment', 'middle', 'FontWeight', 'bold', 'FontSize', 9);
end

legend(ax1b, [b2, h_uk2], [criteria, {'UKNP In Situ Benchmark (6.54 / 5.82)'}], ...
    'Location', 'southoutside', 'Orientation', 'horizontal', 'NumColumns', 4, 'Box', 'off', 'FontSize', 8.5);
print(fig1, 'Fig2_Dual_Objective_AHP_Scores.png', '-dpng', '-r300');
exportgraphics(fig1, 'Fig2_Dual_Objective_AHP_Scores.pdf', 'ContentType', 'vector');

% --- FIGURE 3: 2D Decision Map for Model 1 ---
fig2 = figure('Units', 'pixels', 'Position', [100, 100, 960, 540], 'Color', 'w');
ax2 = axes(fig2);
ax2.Toolbar.Visible = 'off';
hold(ax2, 'on');
box(ax2, 'on');
imagesc(ax2, w_H_grid * 100, w_T_grid * 100, winner_map_M1, 'AlphaData', ~isnan(winner_map_M1));
set(ax2, 'YDir', 'normal');
cmap_2d = [0.76, 0.90, 0.78; 0.75, 0.86, 0.96; 0.96, 0.88, 0.72];
colormap(ax2, cmap_2d);
caxis(ax2, [0.5, 3.5]);
contour(ax2, WH * 100, WT * 100, winner_map_M1, [1.5, 2.5], 'LineColor', 'k', 'LineWidth', 1.8);
plot(ax2, w_M1(1) * 100, w_M1(2) * 100, 'kp', 'MarkerSize', 14, 'MarkerFaceColor', [1, 0.84, 0]);
text(ax2, w_M1(1) * 100 + 1.5, w_M1(2) * 100, sprintf('Model 1 Baseline\n(H=%.1f%%, T=%.1f%%)', w_M1(1) * 100, w_M1(2) * 100), ...
'FontWeight', 'bold', 'FontSize', 9, 'BackgroundColor', [1, 1, 1, 0.85]);
p_honje = patch(NaN, NaN, cmap_2d(1, :), 'EdgeColor', 'k');
p_halim = patch(NaN, NaN, cmap_2d(2, :), 'EdgeColor', 'k');
p_star  = plot(NaN, NaN, 'kp', 'MarkerSize', 11, 'MarkerFaceColor', [1, 0.84, 0]);
legend(ax2, [p_honje, p_halim, p_star], ...
{sprintf('Mount Honje / JRSCA Rank #1 (%.1f%%)', pct_2D_Honje), ...
sprintf('Mount Halimun-Salak NP Rank #1 (%.1f%%)', pct_2D_Halimun), ...
'Model 1 Baseline Weights'}, ...
'Location', 'northeast', 'FontSize', 9, 'Box', 'on');
xlabel(ax2, 'Habitat & Forage Weight (%)', 'FontWeight', 'bold', 'FontSize', 11);
ylabel(ax2, 'Geophysical / Tsunami Safety Weight (%)', 'FontWeight', 'bold', 'FontSize', 11);
title(ax2, '2D Weight Sensitivity Map: Model 1 Optimal Candidate Across Feasible Simplex', 'FontWeight', 'bold', 'FontSize', 12);
xlim(ax2, [10, 80]);
ylim(ax2, [5, 75]);
grid(ax2, 'on');
print(fig2, 'Fig3_2D_Sensitivity_Map.png', '-dpng', '-r300');
exportgraphics(fig2, 'Fig3_2D_Sensitivity_Map.pdf', 'ContentType', 'vector');
% --- FIGURE 4: Upgraded Monte Carlo Stress Test ---
fig3 = figure('Units', 'pixels', 'Position', [120, 120, 980, 500], 'Color', 'w');
ax3 = axes(fig3);
ax3.Toolbar.Visible = 'off';
hold(ax3, 'on');
grid(ax3, 'on');
box(ax3, 'on');
plot(ax3, noise_grid, prob_M1_Honje_top1, '-o', 'Color', [0.13, 0.55, 0.13], 'LineWidth', 2.4, 'MarkerSize', 5, ...
'DisplayName', 'Model 1: Mount Honje / JRSCA Holds Rank #1 (%)');
plot(ax3, noise_grid, prob_M2_Halimun_top1, '-s', 'Color', [0.12, 0.47, 0.71], 'LineWidth', 2.4, 'MarkerSize', 5, ...
'DisplayName', 'Model 2: Mount Halimun-Salak NP Holds Rank #1 (%)');
xlabel(ax3, 'Additive Sub-Score Uncertainty Amplitude (\pm Points on 0–10 Scale) + Dirichlet Weights', 'FontWeight', 'bold', 'FontSize', 10.5);
ylabel(ax3, 'Rank #1 Retention Probability Across 5,000 Trials (%)', 'FontWeight', 'bold', 'FontSize', 10.5);
title(ax3, 'Monte Carlo Stress Test: Rank #1 Robustness Under Additive Score & Dirichlet Weight Noise', 'FontWeight', 'bold', 'FontSize', 12);
ylim(ax3, [40, 105]);
xlim(ax3, [0, 2.0]);
legend(ax3, 'Location', 'southwest', 'FontSize', 9.5, 'Box', 'on');
print(fig3, 'Fig4_MonteCarlo_Additive_StressTest.png', '-dpng', '-r300');
exportgraphics(fig3, 'Fig4_MonteCarlo_Additive_StressTest.pdf', 'ContentType', 'vector');
% --- FIGURE 5: Post-Tsunami Scenarios (Model 1) ---
fig4 = figure('Units', 'pixels', 'Position', [140, 140, 1020, 500], 'Color', 'w');
ax4 = axes(fig4);
ax4.Toolbar.Visible = 'off';
hold(ax4, 'on');
grid(ax4, 'on');
box(ax4, 'on');
g_scores = [S_M1(sort_M1), S_scenA_M1(sort_M1), S_scenB_M1(sort_M1)];
err_lo = [
S_M1(sort_M1)       - prctile(mc_M1_scores(sort_M1, :), 2.5, 2), ...
S_scenA_M1(sort_M1) - prctile(mc_scenA(sort_M1, :),     2.5, 2), ...
S_scenB_M1(sort_M1) - prctile(mc_scenB(sort_M1, :),     2.5, 2)
];
err_hi = [
prctile(mc_M1_scores(sort_M1, :), 97.5, 2) - S_M1(sort_M1), ...
prctile(mc_scenA(sort_M1, :),     97.5, 2) - S_scenA_M1(sort_M1), ...
prctile(mc_scenB(sort_M1, :),     97.5, 2) - S_scenB_M1(sort_M1)
];
b4 = bar(ax4, g_scores, 'grouped', 'BarWidth', 0.72);
b4(1).FaceColor = [0.20, 0.45, 0.70];
b4(2).FaceColor = [0.85, 0.33, 0.10];
b4(3).FaceColor = [0.18, 0.58, 0.36];
for g = 1:3
b4(g).EdgeColor = 'none';
x_p = b4(g).XEndPoints;
y_p = b4(g).YEndPoints;
errorbar(ax4, x_p, y_p, err_lo(:, g), err_hi(:, g), 'k', 'LineStyle', 'none', 'LineWidth', 1.2, 'CapSize', 5, 'HandleVisibility', 'off');
[~, r_idx] = sort(g_scores(:, g), 'descend');
r_vec = zeros(4, 1);
r_vec(r_idx) = 1:4;
for p = 1:4
text(ax4, x_p(p), y_p(p) + err_hi(p, g) + 0.12, sprintf('%.2f\n(#%d)', y_p(p), r_vec(p)), ...
'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom', 'FontSize', 8.5, 'FontWeight', 'bold');
end
end
set(ax4, 'XTick', 1:4, 'XTickLabel', short_cand(sort_M1), 'FontWeight', 'bold', 'FontSize', 9.5);
ylim(ax4, [0, 10.5]);
ylabel(ax4, 'Composite Suitability Score (0–10)', 'FontWeight', 'bold', 'FontSize', 11);
title(ax4, 'Model 1: Baseline vs. Post-Tsunami Scenarios (with \pm1.0 pt Additive + Dirichlet 95% PI)', 'FontWeight', 'bold', 'FontSize', 11.5);
legend(ax4, {'Baseline Score', 'Scenario A: Unbuffered Low-Elevation (<30 m)', 'Scenario B: Vertical Micro-Siting (>100 m a.s.l.)'}, ...
'Location', 'southoutside', 'Orientation', 'horizontal', 'Box', 'off', 'FontSize', 9);
print(fig4, 'Fig5_PostTsunami_Scenarios.png', '-dpng', '-r300');
exportgraphics(fig4, 'Fig5_PostTsunami_Scenarios.pdf', 'ContentType', 'vector');
fprintf('Revision script completed successfully. All figures and Excel tables saved.\n');
%% Helper Function 1: Exact Principal Eigenvector AHP Calculation
function [weights, lambda_max, CI, CR] = compute_ahp_weights(M)
n = size(M, 1);
RI_table = [0, 0, 0.58, 0.90, 1.12, 1.24, 1.32, 1.41, 1.45, 1.49];
[V, D] = eig(M);
[lambda_max, max_idx] = max(real(diag(D)));
v_max = real(V(:, max_idx));
weights = v_max / sum(v_max);
CI = (lambda_max - n) / (n - 1);
CR = CI / RI_table(n);
end
%% Helper Function 2: Upgraded Monte Carlo Engine
function [mc_scores, mc_ranks, mc_uknp] = run_upgraded_mc(sub_scores, uknp_scores, w_base, add_amp, kappa, rho, N_trials, has_honje)
n_sites = size(sub_scores, 1);
n_crit  = length(w_base);
mc_scores = zeros(n_sites, N_trials);
mc_ranks  = zeros(n_sites, N_trials);
mc_uknp   = zeros(1, N_trials);
alpha_dir = kappa * w_base(:)';
for m = 1:N_trials
noise_mat = add_amp * (2 * rand(n_sites, n_crit) - 1);
noise_uk  = add_amp * (2 * rand(1, n_crit) - 1);
if has_honje && rho > 0
for c_idx = [2, 3]
shared_shock = noise_uk(c_idx);
indep_shock  = noise_mat(1, c_idx);
noise_mat(1, c_idx) = rho * shared_shock + sqrt(1 - rho^2) * indep_shock;
end
end
sub_pert = min(max(sub_scores + noise_mat, 0), 10);
uk_pert  = min(max(uknp_scores + noise_uk, 0), 10);
g_draws = gamrnd(alpha_dir, 1);
w_pert  = (g_draws / sum(g_draws))';
s_m = sub_pert * w_pert;
mc_scores(:, m) = s_m;
mc_uknp(m)      = uk_pert * w_pert;
[~, idx_m] = sort(s_m, 'descend');
r_m = zeros(n_sites, 1);
r_m(idx_m) = 1:n_sites;
mc_ranks(:, m) = r_m;
end
end