select
    date_trunc(data_atendimento, month) as mes,
    sum(valor) as faturamento,
    case
        when sum(valor) > 250 then 'bom'
        else 'fraco'
    end as desempenho
from {{ ref('atendimentos_prata') }}
where status = 'concluido'
group by mes
order by mes