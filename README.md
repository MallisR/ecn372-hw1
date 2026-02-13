# ecn372-hw1
Homework 1 for ECN372

The repo structure is all folders are in ecn372-hw1. Inside this folder, there is scripts, src, and output folders. Inside src is packages.R. Inside scripts is bubbletrends.R. Inside output is bubbletrends.png and heatmap.png.

When replicating the code, run everything in packages.R. Then run lines 1-2 in bubbletrends.R. Then run lines 9-15 in bubbletrends.R. This will produce bubbletrends.png. Then run lines 18-49 in bubbletrends.R. This will prooduce heatmap.png.

I first made packages.R and ensured that the required packages exist on the computer and if not it installs them. Then I wrote bubbletrends.R. I first ran the external R script from packages.R and created an output folder. For the first figure I filtered the data, to the year 2007 and made the visuals of the graph. I then created points for the countires and created a trend line. I then scaled GDP by log and labeled everything. Finally, I saved the figure in the output folder. For Figure 2, I started by identifying the top 5 largerst countries by population from each continent in 2007. I then grabbed all of the years for each of these countries. I then plotted the heat map and facetted by continent. I used the AI agent for assistance on this section. I then added a color scale and labeled the graph.

AI Usage

How do I log scale gdpPercap by log?

Checking the current script to see how gdpPercap is handled.
Adding a log10 scale to the y-axis for gdpPercap using scale_y_log10().
bubbletrends.R
+1
  geom_smooth(method = "lm") +  labs(x = "Life Expectancy", y = "GDP Per Person", title = "Relationship between Life Expectancy and GDP Per Person")
  geom_smooth(method = "lm") +  scale_y_log10() +  labs(x = "Life Expectancy", y = "GDP Per Person", title = "Relationship between Life Expectancy and GDP Per Person")
Added scale_y_log10() to log-scale the y-axis (gdpPercap). This applies a base-10 log transformation.
If you need natural log (base e), use scale_y_continuous(trans = "log") instead. scale_y_log10() is the most common choice.
Checking for linting issues:
Added log scaling to the y-axis. The plot now uses a log10 scale for gdpPercap, which helps visualize data with a wide range of values.



How do I make figure 4 a heatmap, do not change any code, just tell me how to get it done

Checking your scripts to identify figure 4 and how it's created.
In your script, Figure 4 is described in the comment as a heatmap but is currently drawn as a line plot (geom_line()). The data used for it (top5_countries) is also only for year == 2007, so you have one row per country and no time dimension.
To turn Figure 4 into a real heatmap, you’d do this conceptually (no code edits from me, just the steps):
Get the same set of countries
Keep your current logic: filter to 2007, then take the top 5 by pop per continent. That gives you the list of countries you want in the heatmap.
Build a time-series dataset for those countries
Use that list of countries to filter the full gapminder data (all years), not just 2007. So you have one row per country–year, with columns such as country, year, lifeExp, and optionally continent.
Switch to a heatmap geom
Use geom_tile() (or geom_raster()) instead of geom_line(), with:
x: year
y: country (or something like country within continent if you facet or order that way)
fill: lifeExp
Control the color scale
Add a fill scale so color represents life expectancy, e.g. scale_fill_viridis_c() or scale_fill_gradient() (with two colors), and set a clear name in labs() (e.g. fill = "Life expectancy").
Adjust layout
For many countries, make the heatmap readable by:
Putting country on the y-axis and year on the x-axis (as above), and/or
Using facet_wrap(~ continent) so each continent’s top 5 countries are in a separate small heatmap.
So in short: keep your top-5-per-continent (2007) step, then use that to subset gapminder for all years, and plot with geom_tile() (or geom_raster()) using year, country, and lifeExp as x, y, and fill.