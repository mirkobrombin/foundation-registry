# Foundation API Reference

## Package `sinty.charts`

### Types

#### `Axis`

One axis of a chart; limits that are not a number are automatic.

```foundation
struct Axis
```

Implements: `Cloner<Axis>`.

Fields:

- `Title String`

  The title shown along the axis.
- `Min f64`

  The lowest value shown.
- `Max f64`

  The highest value shown.
- `MajorUnit f64`

  The distance between major ticks.
- `LogBase f64`

  The base of a logarithmic scale, or zero.
- `NumberFormat String`

  The format of the tick labels.
- `Visible bool`

  Whether the axis is drawn.
- `Gridlines bool`

  Whether gridlines are drawn.
- `Reverse bool`

  Whether the axis runs backwards.

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) Axis
```

#### `ChartPainter`

Draws charts with cairo and pango in the look of the Singularity
Desktop. The formatter writes numbers whose format is set.

```foundation
struct ChartPainter<F>
```

Fields:

- `Dark bool`

  Draws for a dark surface.
- `Selected bool`

  Draws the frame in the accent colour, as for a selected chart.
- `Frame bool`

  Draws the rounded surface and border around the chart.
- `FontScale f64`

  Multiplies every text size.
- `FontFamily String`

  The font family, as pango parses it.
- `Formatter F`

  Writes numbers that have a format.

##### Methods

###### `Draw`

Draws a chart into a box of a width and height at the origin.

```foundation
fn Draw<F NumberFormatter>(self, cr Canvas, spec ChartSpec, w f64, h f64) void
```

###### `FormatValue`

Writes a value in a format; empty and General use GeneralNumber.

```foundation
fn FormatValue<F NumberFormatter>(self, value f64, numberFormat String) String
```

###### `RenderImage`

Draws a chart into a new image of a size in pixels times a scale.

```foundation
fn RenderImage<F NumberFormatter>(self, spec ChartSpec, width i32, height i32, scale f64) own ImageSurface
```

###### `SeriesColor`

Returns the colour of a series: its own when set, else the palette.

```foundation
fn SeriesColor<F NumberFormatter>(self, spec ChartSpec, index i32) String
```

#### `ChartSpec`

Everything that describes a chart apart from where it is drawn.

```foundation
struct ChartSpec
```

Implements: `Cloner<ChartSpec>`.

Fields:

- `Kind ChartType`

  The kind of chart.
- `Grouping Grouping`

  How series share a category.
- `Title String`

  The title.
- `Legend LegendPosition`

  Where the legend sits.
- `XAxis Axis`

  The category axis.
- `YAxis Axis`

  The value axis.
- `Y2Axis Axis`

  The secondary value axis.
- `Series Vec<Series>`

  The series in order.
- `Categories List`

  The category labels of the chart.
- `GapWidth i32`

  The gap between bar groups, in percent of a bar.
- `Overlap i32`

  How much bars of a group overlap, in percent.
- `HoleSize i32`

  The hole of a doughnut, in percent.
- `Markers bool`

  Whether lines have markers.
- `Smooth bool`

  Whether lines are smoothed.
- `DataLabels bool`

  Whether values are labelled.
- `VaryColors bool`

  Whether points of one series take different colours.
- `LinesOnScatter bool`

  Whether scatter points are joined.
- `FilledRadar bool`

  Whether radar areas are filled.
- `Bins i32`

  The number of histogram bins, or zero for automatic.
- `BinWidth f64`

  The width of histogram bins, or not a number for automatic.
- `FirstSliceAngle i32`

  The angle of the first pie slice in degrees.
- `Style i32`

  The style number.
- `Palette String`

  The palette name.

##### Methods

###### `CategoryLabels`

Returns the category labels: the chart's own, else the first series
that has some, else the numbers from 1 up to the longest series.

```foundation
fn CategoryLabels(self) List
```

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) ChartSpec
```

###### `HasSecondary`

Reports whether any series uses the secondary axis.

```foundation
fn HasSecondary(self) bool
```

###### `IsCombo`

Reports whether a series is drawn as another kind than the chart.

```foundation
fn IsCombo(self) bool
```

###### `TypeOf`

Returns the chart kind a series is drawn as.

```foundation
fn TypeOf(self, series Series) ChartType
```

#### `DataTable`

A grid of texts that a chart can be built from or written into.

```foundation
struct DataTable
```

Fields:

- `Rows i32`

  The number of rows.
- `Columns i32`

  The number of columns.

##### Methods

###### `Number`

Returns a cell read as a number, or not a number.

```foundation
fn Number(self, row i32, column i32) f64
```

###### `Resize`

Changes the size of the table, keeping the cells that still fit and
leaving new ones empty.

```foundation
fn Resize(&self, rows i32, columns i32) void
```

###### `SetNumber`

Sets a cell to a number written the way chart XML stores it.

```foundation
fn SetNumber(&self, row i32, column i32, value f64) void
```

###### `SetText`

Sets a cell, growing the table when it lies outside.

```foundation
fn SetText(&self, row i32, column i32, value String) void
```

###### `Text`

Returns a cell, or an empty text outside the table.

```foundation
fn Text(self, row i32, column i32) String
```

###### `ToSpec`

Builds a chart from the table on top of a style chart whose series
keep their looks in order.

```foundation
fn ToSpec(self, style ChartSpec, layout TableLayout) ChartSpec
```

#### `DrawingMlPart`

A chart part written by WriteDrawingMlAny.

```foundation
struct DrawingMlPart
```

Fields:

- `Xml String`

  The part itself.
- `Extended bool`

  Tells that it is an extended chart part.

#### `ErrorBars`

Error bars drawn over a series.

```foundation
struct ErrorBars
```

Implements: `Cloner<ErrorBars>`.

Fields:

- `Kind ErrorBarType`

  How the bars are measured.
- `Amount f64`

  The amount the measure takes.

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) ErrorBars
```

#### `GeneralNumbers`

Writes every number in the general format: short, with K, M and B for
thousands, millions and billions, and whole percents for formats that
end in %.

```foundation
struct GeneralNumbers
```

Implements: `NumberFormatter`.

##### Methods

###### `FormatNumber`

Writes a value; formats other than percent are written as General.

```foundation
fn FormatNumber(self, value f64, numberFormat String) String
```

#### `Series`

One series of values with where they come from and how they are drawn.

```foundation
struct Series
```

Implements: `Cloner<Series>`.

Fields:

- `Name String`

  The name shown in the legend.
- `NameRef String`

  The cell reference of the name.
- `ValuesRef String`

  The cell reference of the values.
- `CategoriesRef String`

  The cell reference of the categories.
- `XRef String`

  The cell reference of the x values.
- `SizesRef String`

  The cell reference of the bubble sizes.
- `Values Numbers`

  The values, not a number where a cell is empty.
- `Categories List`

  The category labels the series brings.
- `XValues Numbers`

  The x values of scatter and bubble charts.
- `Sizes Numbers`

  The bubble sizes.
- `HasType bool`

  Whether the series has its own chart kind.
- `Kind ChartType`

  The chart kind of the series when it has its own.
- `Secondary bool`

  Whether the series uses the secondary axis.
- `Smooth bool`

  Whether lines are smoothed.
- `Marker MarkerStyle`

  The marker drawn at each point.
- `Color String`

  The colour, or empty for the palette.
- `LineWidth f64`

  The width of lines.
- `Labels bool`

  Whether values are labelled.
- `Trend Option<Trendline>`

  The trend line, if any.
- `Errors Option<ErrorBars>`

  The error bars, if any.

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) Series
```

#### `TableLayout`

Says how a table maps onto series.

```foundation
struct TableLayout
```

Fields:

- `SeriesInRows bool`

  Each row is a series instead of each column.
- `FirstRowNames bool`

  The first row holds names.
- `FirstColumnLabels bool`

  The first column holds labels.

#### `TrendFit`

A fitted trend line: its kind, its coefficients from the constant term
up and how well it fits.

```foundation
struct TrendFit
```

Fields:

- `Kind TrendType`

  The curve the line follows.
- `Coeffs Numbers`

  The coefficients from the constant term up.
- `R2 f64`

  The coefficient of determination of the fit.
- `Valid bool`

  Whether there were enough points to fit the line.

##### Methods

###### `Equation`

Writes the trend line as an equation, or nothing when it is not valid.

```foundation
fn Equation(self) String
```

###### `Predict`

Returns the value of the trend line at x.

```foundation
fn Predict(self, x f64) f64
```

#### `Trendline`

A trend line drawn over a series.

```foundation
struct Trendline
```

Implements: `Cloner<Trendline>`.

Fields:

- `Kind TrendType`

  The curve the line follows.
- `Order i32`

  The order of a polynomial line.
- `Period i32`

  The window of a moving average.
- `ShowEquation bool`

  Whether the equation is shown.
- `ShowR2 bool`

  Whether the coefficient of determination is shown.
- `Name String`

  The name shown in the legend.
- `Forward f64`

  How far the line reaches past the last point.
- `Backward f64`

  How far the line reaches before the first point.

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) Trendline
```

### Enums

#### `ChartType`

Names the kind of chart.

```foundation
enum ChartType
```

Variants:

- `Column`

  Vertical bars.
- `Bar`

  Horizontal bars.
- `Line`

  Lines through the points.
- `Area`

  Filled areas under lines.
- `Pie`

  A pie.
- `Doughnut`

  A ring.
- `Scatter`

  Points at x and y.
- `Bubble`

  Points sized by a third value.
- `Radar`

  Values around a centre.
- `Stock`

  Price ranges.
- `Histogram`

  Counts in value bins.
- `Pareto`

  Sorted counts with their running share.
- `BoxWhisker`

  Quartiles as boxes and whiskers.
- `Waterfall`

  Running totals of changes.
- `Funnel`

  Narrowing stages.
- `Treemap`

  Nested rectangles.
- `Sunburst`

  Nested rings.

#### `ErrorBarType`

Names how error bars are measured.

```foundation
enum ErrorBarType
```

Variants:

- `None`

  No error bars.
- `Fixed`

  A fixed amount.
- `Percentage`

  A share of the value.
- `StdDev`

  Standard deviations.
- `StdErr`

  The standard error.

#### `Grouping`

Names how series share a category.

```foundation
enum Grouping
```

Variants:

- `Clustered`

  Series side by side.
- `Stacked`

  Series stacked.
- `Percent`

  Series stacked to a whole.

#### `LegendPosition`

Names where the legend sits.

```foundation
enum LegendPosition
```

Variants:

- `None`

  No legend.
- `Top`

  Above the plot.
- `Bottom`

  Below the plot.
- `Left`

  Left of the plot.
- `Right`

  Right of the plot.

#### `MarkerStyle`

Names the marker drawn at each point.

```foundation
enum MarkerStyle
```

Variants:

- `Auto`

  The marker the chart picks.
- `None`

  No marker.
- `Circle`

  A circle.
- `Square`

  A square.
- `Diamond`

  A diamond.
- `Triangle`

  A triangle.

#### `TrendType`

Names the curve a trend line follows.

```foundation
enum TrendType
```

Variants:

- `None`

  No trend line.
- `Linear`

  A straight line.
- `Exponential`

  An exponential curve.
- `Logarithmic`

  A logarithmic curve.
- `Polynomial`

  A polynomial of a chosen order.
- `Power`

  A power curve.
- `MovingAverage`

  The average over a sliding window.

### Contracts

#### `NumberFormatter`

Writes a number in a chart format, such as 0.00 or a date code. The
painter calls it for every axis, data and total label whose format is
neither empty nor General.

```foundation
contract NumberFormatter
```

Methods:

##### `FormatNumber`

Writes a value in a format.

```foundation
fn FormatNumber(self, value f64, numberFormat String) String
```

### Functions

#### `BinEdges`

Returns the edges of histogram bins over the values: a number of bins,
or a width, or a width from the spread of the values when both are unset.

```foundation
fn BinEdges(values Numbers, bins i32, width f64) Numbers
```

#### `ChartTypeFromId`

Reads the value back from an identifier or one of its other names.

```foundation
fn ChartTypeFromId(id String) ChartType
```

#### `ChartTypeId`

Returns the identifier a document stores for the value.

```foundation
fn ChartTypeId(value ChartType) String
```

#### `DataTableFromSpec`

Writes a chart into a table: labels in the first column, series names
in the first row and their values below.

```foundation
fn DataTableFromSpec(spec ChartSpec) DataTable
```

#### `DrawingMlChartContentType`

The content type of a DrawingML chart part.

```foundation
fn DrawingMlChartContentType() String
```

#### `DrawingMlChartExContentType`

The content type of an extended chart part.

```foundation
fn DrawingMlChartExContentType() String
```

#### `DrawingMlChartExNamespace`

The namespace of extended Office charts.

```foundation
fn DrawingMlChartExNamespace() String
```

#### `DrawingMlChartExRelationType`

The relationship type that points at an extended chart part.

```foundation
fn DrawingMlChartExRelationType() String
```

#### `DrawingMlChartNamespace`

The namespace of DrawingML charts.

```foundation
fn DrawingMlChartNamespace() String
```

#### `DrawingMlChartRelationType`

The relationship type that points at a DrawingML chart part.

```foundation
fn DrawingMlChartRelationType() String
```

#### `DrawingMlMainNamespace`

The namespace of DrawingML shapes and text.

```foundation
fn DrawingMlMainNamespace() String
```

#### `DrawingMlRelationshipNamespace`

The namespace of package relationships in Office documents.

```foundation
fn DrawingMlRelationshipNamespace() String
```

#### `ErrorBarTypeFromId`

Reads the value back from an identifier or one of its other names.

```foundation
fn ErrorBarTypeFromId(id String) ErrorBarType
```

#### `ErrorBarTypeId`

Returns the identifier a document stores for the value.

```foundation
fn ErrorBarTypeId(value ErrorBarType) String
```

#### `Finite`

Keeps the values that are finite numbers.

```foundation
fn Finite(values Numbers) Numbers
```

#### `Fit`

Fits a trend line of a kind through the points; polynomials take the
order, kept between 2 and 6.

```foundation
fn Fit(kind TrendType, xs Numbers, ys Numbers, order i32) TrendFit
```

#### `GeneralNumber`

Writes a number the way chart labels show it when no format is set.

```foundation
fn GeneralNumber(value f64) String
```

#### `GroupingFromId`

Reads the value back from an identifier or one of its other names.

```foundation
fn GroupingFromId(id String) Grouping
```

#### `GroupingId`

Returns the identifier a document stores for the value.

```foundation
fn GroupingId(value Grouping) String
```

#### `HasAxes`

Reports whether a chart kind is drawn against axes.

```foundation
fn HasAxes(kind ChartType) bool
```

#### `HexPair`

Reads the two hexadecimal digits of a colour such as #2a78d6 that start
at a byte offset.

```foundation
fn HexPair(hex String, at u64) i32
```

#### `Histogram`

Counts the finite values in each bin between consecutive edges.

```foundation
fn Histogram(values Numbers, edges Numbers) Numbers
```

#### `IsExtended`

Reports whether a chart kind is one of the extended chart kinds.

```foundation
fn IsExtended(kind ChartType) bool
```

#### `IsRadial`

Reports whether a chart kind is drawn around a centre.

```foundation
fn IsRadial(kind ChartType) bool
```

#### `LeastSquares`

Solves the least squares polynomial of a degree through the points and
returns its coefficients from the constant term up, or none when the
system is singular.

```foundation
fn LeastSquares(xs Numbers, ys Numbers, degree i32) Numbers
```

#### `LegendPositionFromId`

Reads the value back from an identifier or one of its other names.

```foundation
fn LegendPositionFromId(id String) LegendPosition
```

#### `LegendPositionId`

Returns the identifier a document stores for the value.

```foundation
fn LegendPositionId(value LegendPosition) String
```

#### `MarkerStyleFromId`

Reads the value back from an identifier or one of its other names.

```foundation
fn MarkerStyleFromId(id String) MarkerStyle
```

#### `MarkerStyleId`

Returns the identifier a document stores for the value.

```foundation
fn MarkerStyleId(value MarkerStyle) String
```

#### `Mean`

Returns the mean of the values that are numbers.

```foundation
fn Mean(values Numbers) f64
```

#### `MovingAverage`

Averages each value with the ones before it over a period; the first
values, and windows with no numbers, are not a number.

```foundation
fn MovingAverage(ys Numbers, period i32) Numbers
```

#### `NewAxis`

Returns a visible automatic axis with gridlines.

```foundation
fn NewAxis() Axis
```

#### `NewChartPainter`

Returns a painter for a light surface that writes every number in the
general format.

```foundation
fn NewChartPainter() ChartPainter<GeneralNumbers>
```

#### `NewChartSpec`

Returns a clustered column chart with the defaults of a new one.

```foundation
fn NewChartSpec() ChartSpec
```

#### `NewDataTable`

Returns an empty table of a size.

```foundation
fn NewDataTable(rows i32, columns i32) DataTable
```

#### `NewErrorBars`

Returns fixed error bars of one unit.

```foundation
fn NewErrorBars() ErrorBars
```

#### `NewSeries`

Returns an empty column series.

```foundation
fn NewSeries() Series
```

#### `NewTableLayout`

Returns the usual layout: series in columns, names in the first row and
labels in the first column.

```foundation
fn NewTableLayout() TableLayout
```

#### `NewTrendline`

Returns a linear trend line with the defaults of a new one.

```foundation
fn NewTrendline() Trendline
```

#### `OdfMediaType`

The media type of an OpenDocument chart.

```foundation
fn OdfMediaType() String
```

#### `PaletteColor`

Returns the eight colours of the chart palette for a light or a dark
surface.

```foundation
fn PaletteColor(index i32, dark bool) String
```

#### `ParseXmlNumber`

Reads a number from chart XML; blank or unreadable text is not a number.

```foundation
fn ParseXmlNumber(value String) f64
```

#### `QuartileExc`

Returns the exclusive quartile at p of values already sorted.

```foundation
fn QuartileExc(sorted Numbers, p f64) f64
```

#### `ReadDrawingMlChart`

Reads a DrawingML chart part, plain or extended, or nothing when it is
not well formed or holds no chart.

```foundation
fn ReadDrawingMlChart(source String) Option<ChartSpec>
```

#### `ReadOdfContent`

Reads the content part of an OpenDocument chart, or nothing when it is
not well formed or holds no chart.

```foundation
fn ReadOdfContent(source String) Option<ChartSpec>
```

#### `Sorted`

Returns the finite values from the smallest.

```foundation
fn Sorted(values Numbers) Numbers
```

#### `Stdev`

Returns the sample standard deviation of the values that are numbers.

```foundation
fn Stdev(values Numbers) f64
```

#### `TrendNumber`

Formats a coefficient with four significant digits and an upper case
exponent, as trend line labels show it.

```foundation
fn TrendNumber(value f64) String
```

#### `TrendTypeFromId`

Reads a trend type back from its identifier or its long name.

```foundation
fn TrendTypeFromId(id String) TrendType
```

#### `TrendTypeId`

Returns the identifier a document stores for a trend type.

```foundation
fn TrendTypeId(kind TrendType) String
```

#### `WriteDrawingMlAny`

Writes a chart as a plain or an extended chart part, whichever its kind
needs.

```foundation
fn WriteDrawingMlAny(spec ChartSpec) DrawingMlPart
```

#### `WriteDrawingMlChart`

Writes a chart as a DrawingML chart part.

```foundation
fn WriteDrawingMlChart(spec ChartSpec) String
```

#### `WriteDrawingMlChartEx`

Writes a chart as an extended Office chart part, for the kinds that
plain DrawingML has no element for.

```foundation
fn WriteDrawingMlChartEx(spec ChartSpec) String
```

#### `WriteOdfContent`

Writes the content part of an OpenDocument chart, with its data in a
local table and its size in centimetres.

```foundation
fn WriteOdfContent(spec ChartSpec, width f64, height f64) String
```

#### `WriteOdfStyles`

Writes the styles part of an OpenDocument chart.

```foundation
fn WriteOdfStyles() String
```

#### `XmlEscape`

Escapes a text for chart XML, dropping control characters other than
tab, carriage return and line feed.

```foundation
fn XmlEscape(value String) String
```

#### `XmlNumber`

Writes a number for chart XML with the fewest digits that read back
exactly, or nothing when it is not a number.

```foundation
fn XmlNumber(value f64) String
```
