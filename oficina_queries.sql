SELECT nome, telefone FROM Cliente;

SELECT * FROM Veiculo WHERE ano > 2018;

SELECT OrdemServico_idOS, SUM(quantidade * valorUnitario) AS custoTotalServicos
FROM Servico_has_OrdemServico
GROUP BY OrdemServico_idOS;

SELECT * FROM OrdemServico ORDER BY dataEmissao DESC;

SELECT idEquipe, COUNT(*) AS totalOS
FROM OrdemServico
GROUP BY idEquipe
HAVING COUNT(*) > 1;

SELECT c.nome AS Cliente, v.modelo AS Veiculo, os.status, os.valorTotal
FROM Cliente c
JOIN Veiculo v ON c.idCliente = v.idCliente
JOIN OrdemServico os ON v.idVeiculo = os.idVeiculo;
