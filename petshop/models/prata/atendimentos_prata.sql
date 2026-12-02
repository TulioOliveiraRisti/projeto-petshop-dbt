select
    id_atendimento,
    initcap(trim(nome_cliente)) as nome_cliente,
    lower(trim(email)) as email,
    lower(trim(servico)) as servico,
    lower(trim(status)) as status,
    valor,
    data_atendimento,
    case
        when valor < 70 then 'barato'
        when valor < 150 then 'medio'
        else 'caro'
    end as faixa_preco
from {{ source('petshop', 'atendimentos_bronze') }}