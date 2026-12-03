{% snapshot customer_snapshot %}
{{
	config(
		unique_key='customer_id',
		strategy='check',
		check_cols=['region']
	)
}}

select *
from {{ ref('raw_customers') }}

{% endsnapshot %}
