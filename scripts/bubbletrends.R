source("src/packages.R")
dir.create("output", showWarnings = FALSE, recursive = TRUE)
head(gapminder)
tail(gapminder)
glimpse(gapminder)
summary(gapminder)

# Figure 1
gm2007 <- gapminder %>% filter(year == 2007)
ggplot(gapminder, aes(x = gdpPercap, y = lifeExp, size = pop, color = continent)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  scale_x_log10() +
  labs(x = "GDP Per Person", y = "Life Expectancy", title = "Relationship between 2007 GDP Per Person and Life Expectancy")
ggsave("output/bubbletrends.png")

# Figure 4: Heatmap of life expectancy over time for top 5 counties per continent by population in 2007
top5 <- gapminder %>%
  filter(year == 2007) %>%
  group_by(continent) %>%
  slice_max(pop, n = 5) %>%
  ungroup() %>%
  select(country)

heat_df <- gapminder %>%
  semi_join(top5, by = "country")

  ggplot(heat_df,
       aes(x = year,
           y = country,
           fill = lifeExp)) +

  geom_tile() +

  facet_wrap(~ continent, scales = "free_y") +

  scale_fill_viridis_c(name = "Life Exp") +

  theme_minimal() +
  theme(legend.position = "bottom") +

  labs(
    x = "Year",
    y = NULL,
    title = "Heatmap of Life Expectancy Over Time",
    subtitle = "Top 5 countries per continent by population in 2007"
  )

ggsave("output/heatmap.png", width = 9, height = 6)
