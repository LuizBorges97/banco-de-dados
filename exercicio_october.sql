

--1 
SELECT * 
FROM Visitante
WHERE DataNascimento < '1995'

--2
SELECT Nome, CapacidadePorHora
FROM Estande
WHERE CapacidadePorHora > 100;

--3
SELECT *
FROM Banda
WHERE Nome LIKE '%Rock%';

--4
SELECT COUNT(*) AS TotalVisitantes
FROM Visitante;

--5
SELECT IdTipoIngresso, COUNT(*) AS QuantidadeVendida
from Ingresso
GROUP BY IdTipoIngresso

--6
SELECT *
FROM Apresentacao
WHERE DataApresentacao between '2025-10-10' and '2025-10 -12'

--7
SELECT IdEstande, COUNT(*) AS quantidadeVendedores 
FROM vendedor 
GROUP BY IdEstande

--8
SELECT *
FROM Ingresso
WHERE DataCompra between '2025-09-25' and '2025-09-30';

--9
SELECT p.Nome AS NomePalco,
COUNT (a.Id) AS QuantidadeApresentacoes
FROM Palco p
left join Apresentacao a ON a.IdPalco = p.Id
GROUP BY p.Nome

--10
SELECT MAX(CapacidadePorHora) AS CapacidadeMaxima,
       MIN(CapacidadePorHora) AS CapacidadeMinima
FROM Estande;