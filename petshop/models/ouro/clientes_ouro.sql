select
    email,
    max(nome_cliente) as nome_cliente,
    count(*) as visitas,
    sum(valor) as total_gasto,
    case
        when count(*) >= 2 then 'fiel'
        else 'novo'
    end as tipo_cliente
from {{ ref('atendimentos_prata') }}
where status = 'concluido'
group by email
order by total_gasto desc