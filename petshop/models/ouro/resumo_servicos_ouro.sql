select
    servico,
    count(*) as total_atendimentos,
    count(case when status = 'concluido' then 1 end) as concluidos,
    count(case when status = 'cancelado' then 1 end) as cancelados,
    sum(case when status = 'concluido' then valor else 0 end) as faturamento
from {{ ref('atendimentos_prata') }}
group by servico
order by faturamento desc