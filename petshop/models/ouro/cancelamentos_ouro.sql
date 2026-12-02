select
    count(*) as total_cancelados
from {{ ref('atendimentos_prata') }}
where status = 'cancelado'