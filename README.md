# proxy-mem-scores

- `0_exploration_2016.Rmd` This script constructs and compares IQCODE scores between HCAP and  2016 data. It aligns proxy relationships, creates matched samples, and evaluates agreement using correlation analyses (overall, by subgroup, and item-level), with visualizations including overlaid histograms of IQCODE scores and scatter plots comparing HCAP and Core scores across groups

- `0b_exploration_2000.Rmd` This script constructs and compares IQCODE scores between ADAMS and RAND 2000 data, aligns proxy relationships, creates matched samples, and evaluates agreement using overall, subgroup, and item-level correlation analyses, with scatter plot visualizations

- `1_table_1_and_data_construction.Rmd` This script performs data import, cleaning, and merging for HRS HCAP and RAND datasets, recoding key demographic and health variables into analysis-ready formats. It applies inclusion criteria to retain participants with both respondent and informant data, then generates Table 1 summaries to describe the sample. The script also compares delayed word recall scores between HCAP and RAND Core data. Finally, it prepares cleaned datasets for 2016 (training) and 2022 (validation) to support downstream analyses.

- `2_main_analysis.Rmd` This script performs score harmonization and modeling using HCAP and RAND data. It applies equipercentile equating to align delayed recall scores between datasets, constructs cleaned analytic variables, and builds total word scores. A set of candidate linear models is evaluated using cross-validation to select the best-performing model, which is then validated on 2022 data. The script also includes diagnostic analyses to compare observed and predicted scores across key subgroups and extends the model to RAND data to estimate proxy-based word scores and examine trajectories over time.

- `2b_analysis_2010.Rmd` Replicate the methods used in the main analysis for the 2010 and 2020 data.

- `3_compare_jorm_score_plot.Rmd` Check 2016 HCAP sample to see how many people we dropped from the cross-validation sample because they had only proxy scores. Among these people, show distribution of IQCODE scores so we can compare to the distribution in the cross-validation sample. This script generates plots

- `3_compare_jorm_score_plot.Rmd` Pull the correlation of the IQCODE and word recall in both the HCAP 2016 and ADAMS sample for people who have proxy and self respondents. We classified participants with both a total word recall score and a Jorm score as having both proxy and self responses. We calculated both Pearson and polychoric correlations, retaining the polychoric correlation for comparison.

- `LB_read_da.R` Write a function to read HRS .DA files into R
