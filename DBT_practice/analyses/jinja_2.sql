{%- set apples = ['gala', 'fuji', 'honeycrisp', 'granny smith', 'pink lady'] -%}

{%  for apple in apples %}
    {% if apple != 'gala' %}
        {{ apple }}
    {% else %}
        I hate {{ apple }}
    {% endif %}
{% endfor %}