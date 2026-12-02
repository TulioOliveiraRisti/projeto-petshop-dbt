select
    servico,
    count(distinct email) as clientes_diferentes
from {{ ref('atendimentos_prata') }}
group by servico