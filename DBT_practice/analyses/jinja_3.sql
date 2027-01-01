{% set inc_flag = 1 %}
{% set last_load = 3 %}

{% set cols_list = ["sales_id","date_sk","gross_amount"] %}

SELECT

    {% for i in cols_list %}
        {{ i }}
        {% if not loop.last %}, {% endif %}
    {% endfor %}

FROM
    {{ ref('bronze_sales') }}

{% if inc_flag == 1 %}

    WHERE date_sk > {{ last_load }}

{% endif %}



{#
example of Dynamic Incremental Load using Jinja in DBT.
{{
    config(
        materialized='incremental',
        unique_key='sales_id'
    )
}}

SELECT
    sales_id,
    date_sk,
    order_amount
FROM {{ ref('bronze_sales') }}

{% if is_incremental() %}
    -- Automatically grabs the max date_sk already loaded in this table
    WHERE date_sk > (SELECT COALESCE(MAX(date_sk), 0) FROM {{ this }})
{% endif %}
#}