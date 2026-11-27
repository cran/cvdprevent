## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

# function to load example data
load_example <- function(name) {
  readRDS(
    file = here::here("inst", "extdata", glue::glue("{name}.rds"))
  )
}

## ----setup--------------------------------------------------------------------
# avoid warnings about the different heading
options(rmarkdown.html_vignette.check_title = FALSE)

# load the package library
library(cvdprevent)

## -----------------------------------------------------------------------------
load_example("cvd_time_period_list_noarg") |> 
  dplyr::filter(IndicatorTypeName == 'Standard') |>
  dplyr::slice_max(order_by = TimePeriodID, n = 4) |>
  dplyr::select(TimePeriodID, TimePeriodName) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_time_period_list_2") |> 
  dplyr::slice_max(order_by = TimePeriodID, n = 4) |>
  dplyr::select(
    IndicatorTypeID,
    IndicatorTypeName,
    TimePeriodID,
    TimePeriodName
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_time_period_system_levels") |> 
  dplyr::slice_max(order_by = TimePeriodID) |>
  dplyr::select(TimePeriodID, TimePeriodName, SystemLevelID, SystemLevelName) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_area_system_level_17") |> 
  dplyr::select(SystemLevelID, SystemLevelName) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_area_system_level_time_periods")|>
  dplyr::filter(SystemLevelName == 'Practice') |>
  dplyr::slice_max(order_by = TimePeriodID, n = 4) |>
  dplyr::select(SystemLevelID, SystemLevelName, TimePeriodID, TimePeriodName) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_area_list_17_4") |> 
  dplyr::select(SystemLevelName, AreaID, AreaCode, AreaName) |>
  dplyr::slice_head(n = 4) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list <- load_example("cvd_area_details_17_7922")

## -----------------------------------------------------------------------------
returned_list$area_details |>
  dplyr::select(AreaCode, AreaName, SystemLevelID) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list$area_parent_details |>
  dplyr::select(AreaID, AreaName, SystemLevelID) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list$area_child_details |>
  dplyr::select(AreaID, AreaName, SystemLevelID) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_area_unassigned_17_5") |>
  dplyr::slice_head(n = 4) |>
  dplyr::select(SystemLevelName, AreaID, AreaName) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_area_unassigned_17_1") |>
  dplyr::select(SystemLevelName, AreaID, AreaName) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_area_search_foo_17") |>
  dplyr::select(AreaID, AreaName, AreaCode) |>
  gt::gt()

## -----------------------------------------------------------------------------
return_list <- load_example("cvd_area_nested_subsystems_8030")
return_list |> summary()

## -----------------------------------------------------------------------------
return_list$level_1 |> gt::gt()

## -----------------------------------------------------------------------------
return_list$level_2 |>
  dplyr::slice_head(n = 4) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_area_flat_subsystems_5") |> dplyr::glimpse()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_list_17_5") |>
  dplyr::select(IndicatorID, IndicatorCode, IndicatorShortName) |>
  dplyr::slice_head(n = 4) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_metric_list_17_1") |>
  dplyr::filter(IndicatorID == 1, MetricCategoryName == '40-59') |>
  dplyr::count(
    IndicatorID,
    IndicatorShortName,
    MetricID,
    MetricCategoryName,
    CategoryAttribute
  ) |>
  dplyr::select(-n) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list <- load_example("cvd_indicator_17_1103")
returned_list |> summary()

## -----------------------------------------------------------------------------
returned_list$indicators |>
  dplyr::select(IndicatorID, IndicatorCode, IndicatorShortName) |>
  dplyr::arrange(IndicatorID) |>
  dplyr::slice_head(n = 4) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list$metric_categories |>
  dplyr::filter(IndicatorID == 7, MetricCategoryID %in% c(7, 8)) |>
  dplyr::select(
    IndicatorID,
    MetricCategoryTypeName,
    CategoryAttribute,
    MetricCategoryName,
    MetricID
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list$metric_data |>
  dplyr::filter(MetricID %in% c(126, 132)) |>
  dplyr::select(MetricID, Value, Numerator, Denominator) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list$timeseries_data |>
  dplyr::filter(MetricID %in% c(126, 132), !is.na(Value)) |>
  # prepare for plotting
  dplyr::mutate(
    EndDate = as.Date(EndDate, format = '%a, %d %b %Y 00:00:00 GMT'),
    MetricID = MetricID |> as.factor()
  ) |>
  ggplot2::ggplot(ggplot2::aes(
    x = EndDate,
    y = Value,
    group = MetricID,
    colour = MetricID
  )) +
  ggplot2::geom_point() +
  ggplot2::geom_line() + 
  ggplot2::theme_minimal(base_size = 16)

## -----------------------------------------------------------------------------
returned_list <- load_example("cvd_indicator_17_3_34")

## -----------------------------------------------------------------------------
returned_list$indicators |>
  dplyr::select(IndicatorID, IndicatorCode, IndicatorShortName) |>
  dplyr::arrange(IndicatorID) |>
  dplyr::slice_head(n = 4) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_tags") |>
  dplyr::slice_head(n = 5) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_details_7") |>
  dplyr::select(IndicatorID, MetaDataTitle, MetaData) |>
  dplyr::slice_head(n = 5) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_sibling_17_1103_126") |>
  dplyr::select(
    AreaID,
    AreaName,
    Value,
    LowerConfidenceLimit,
    UpperConfidenceLimit
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_child_data_17_74_126") |>
  dplyr::select(
    AreaID,
    AreaName,
    Value,
    LowerConfidenceLimit,
    UpperConfidenceLimit
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list <- load_example("cvd_indicator_data_17_7_701")
returned_list |> summary()

## -----------------------------------------------------------------------------
returned_list$indicator_metrics |> dplyr::glimpse()

## -----------------------------------------------------------------------------
returned_list$area_data |>
  dplyr::filter(MetricCategoryTypeName == "Sex") |>
  dplyr::select(
    AreaID,
    CategoryAttribute,
    Value,
    LowerConfidenceLimit,
    UpperConfidenceLimit
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list$national_data |>
  dplyr::filter(MetricCategoryTypeName == "Sex") |>
  dplyr::select(
    AreaID,
    CategoryAttribute,
    Value,
    LowerConfidenceLimit,
    UpperConfidenceLimit
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_raw_data_17_7_5") |>
  dplyr::slice_head(n = 5) |>
  dplyr::select(AreaCode, AreaName, Value) |>
  gt::gt()

## -----------------------------------------------------------------------------
returned_list <- load_example("cvd_indicator_nationalarea_metric_data_17_553_150")
returned_list |> summary()

## -----------------------------------------------------------------------------
area_data <- returned_list$area
area_data |> gt::gt()

## -----------------------------------------------------------------------------
target_data <- returned_list$target
target_data |> gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_priority_groups") |>
  dplyr::select(
    PriorityGroup,
    PathwayGroupName,
    PathwayGroupID,
    IndicatorID,
    IndicatorName
  ) |>
  dplyr::slice_head(by = PathwayGroupID) |>
  gt::gt(row_group_as_column = TRUE)

## -----------------------------------------------------------------------------
load_example("cvd_indicator_pathway_group_51") |>
  dplyr::select(
    PathwayGroupName,
    PathwayGroupID,
    IndicatorCode,
    IndicatorID,
    IndicatorName
  ) |>
  dplyr::group_by(PathwayGroupName) |>
  gt::gt(row_group_as_column = T)

## -----------------------------------------------------------------------------
load_example("cvd_indicator_group_51") |>
  dplyr::select(
    IndicatorGroupID,
    IndicatorGroupName,
    IndicatorGroupTypeName,
    IndicatorID,
    IndicatorName
  ) |>
  dplyr::group_by(IndicatorGroupID, IndicatorGroupName) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_metric_timeseries_130_705") |>
  # prepare for plotting
  dplyr::mutate(
    TimePeriodName = stats::reorder(TimePeriodName, TimePeriodID)
  ) |>
  ggplot2::ggplot(ggplot2::aes(
    x = TimePeriodName,
    y = Value,
    group = AreaName,
    colour = AreaName
  )) +
  ggplot2::geom_point() +
  ggplot2::geom_line() +
  ggplot2::theme_minimal(base_size = 16) +
  ggplot2::theme(
    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1),
    legend.position = "bottom"
  )

## -----------------------------------------------------------------------------
load_example("cvd_indicator_metric_timeseries_130_705") |>
  dplyr::select(AreaName, TimePeriodName, TimePeriodID, Value) |>
  tidyr::pivot_wider(
    names_from = AreaName,
    values_from = Value
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_person_timeseries_7_705") |>
  dplyr::filter(
    MetricCategoryTypeName == 'Age group',
    !is.na(Value)
  ) |>
  dplyr::mutate(
    TimePeriodName = stats::reorder(TimePeriodName, TimePeriodID)
  ) |>
  ggplot2::ggplot(
    ggplot2::aes(
      x = TimePeriodName,
      y = Value,
      group = MetricCategoryName,
      colour = MetricCategoryName
    )
  ) +
  ggplot2::geom_point() +
  ggplot2::geom_line() +
  ggplot2::theme_minimal(base_size = 16) +
  ggplot2::theme(
    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1),
    legend.position = "bottom"
  )

## -----------------------------------------------------------------------------
load_example("cvd_indicator_person_timeseries_7_705") |>
  dplyr::filter(
    MetricCategoryTypeName == 'Age group',
    !is.na(Value)
  ) |>
  dplyr::select(MetricCategoryName, TimePeriodName, TimePeriodID, Value) |>
  tidyr::pivot_wider(
    names_from = MetricCategoryName,
    values_from = Value
  ) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_metric_systemlevel_comparison_17_1270_705") |>
  dplyr::filter(AreaID %in% c(705:709), !is.na(Value)) |>
  dplyr::select(SystemLevelName, AreaID, AreaName, Value) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_indicator_metric_area_breakdown_17_128_705") |>
  dplyr::select(SystemLevelName, AreaID, AreaName, Value) |>
  gt::gt()

## -----------------------------------------------------------------------------
load_example("cvd_external_resource") |>
  dplyr::filter(ExternalResourceID < 10) |>
  dplyr::select(
    ExternalResourceCategory,
    ExternalResourceSource,
    ExternalResourceTitle
  ) |>
  dplyr::group_by(ExternalResourceCategory) |>
  gt::gt(row_group_as_column = TRUE)

## -----------------------------------------------------------------------------
load_example("cvd_data_availability_6_5") |>
  dplyr::select(
    IndicatorShortName,
    IsAvailable,
    SystemLevelName,
    MetricCategoryTypeID
  ) |>
  dplyr::slice_head(n = 5) |>
  gt::gt()


