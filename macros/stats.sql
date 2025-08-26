{% macro bayesian_average(n, avg, bayes_c=50, bayes_m=3.5) -%}
(({{ n }} * {{ avg }}) + ({{ bayes_c }} * {{ bayes_m }})) / ({{ n }} + {{ bayes_c }})
{%- endmacro %}
