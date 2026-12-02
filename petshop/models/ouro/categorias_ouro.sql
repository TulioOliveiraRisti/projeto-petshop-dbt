select
    count(*) as total_atendimentos,
    count(case when servico = 'banho' or servico = 'tosa' then 1 end) as estetica,
    count(case when servico = 'consulta' then 1 end) as saude
from {{ ref('atendimentos_prata') }}