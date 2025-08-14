--RENOMEAR OS NOMES NAS COLUNAS
select top (10)

FirstName as Nome,
LastName as Sobrenome,
CustomerKey as ID_Cliente,
AddressLine1 as Endereço

from dbo.DimCustomer

--Função de Restrição Where - Aparece somente o nome escolhido
select *

from DimCustomer
where FirstName = 'Jon'

select *

from DimCustomer
where EnglishEducation in ('Bachelors' , 'Partial College' , 'Graduate Degree')
and SpanishOccupation in ('Professional' , 'Gestión')

order by EnglishEducation

--Função de Restrição Where Not In - não parece o nome escolhido
select *
from DimCustomer
where FirstName not in ('Jon' , 'Eugene')

select *

from DimCustomer
where FirstName in ('Jon' , 'Eugene')
and EnglishEducation not in ('Partial College') 
and MaritalStatus not in ('M')

order by FirstName

--Dados Maior> que e Menor< que (Funções Matemáticas)
select 

salesOrderNumber,
OrderQuantity,
UnitPrice,
SalesAmount

from FactResellerSales
where OrderQuantity < = 30
and SalesAmount > = 2000

order by OrderQuantity

--Função de Restrição Where entre valores - Função between é “entre uma coisa e outra”, 
select 

SalesOrderNumber,
OrderQuantity,
UnitPrice,
SalesAmount

from FactResellerSales
where OrderQuantity between 5 and 10
and SalesAmount between 1000 and 50000
and OrderQuantity > = 5

order by OrderQuantity

--Função Between -Entre- (Dados entre 2 valores)
select *

from DimEmployee
where HireDate between '2010' and '2013'

order by HireDate


--Where Is Null - Is Not Null (Excluindo Linhas em Branco)

--comando com as linhas nula
select 
FirstName,
MiddleName,
AddressLine1,
AddressLine2

from dbo.DimCustomer

where AddressLine2 is null 

--comando com as linhas não nulas
select 
FirstName,
MiddleName,
AddressLine1,
AddressLine2

from dbo.DimCustomer

where AddressLine2 is not null

--comando com as linhas não nulas e mudança dos nome  
select 
FirstName as Nome,
MiddleName as 'Nome_do_Meio',
AddressLine1 as 'Primeiro_Endereco',
AddressLine2 as 'Segundo_Endereco'

from dbo.DimCustomer

where AddressLine2 is not null 
and MiddleName is not null

--Order By - Ordenar Avançado (decrescente e crescente)
select 
EmployeeKey,
FirstName, 
LastName,
MiddleName

from DimEmployee

order by EmployeeKey desc 

--Função "in" Restrigindo Consulta
select *

from DimEmployee

where EmployeeKey in (1,9,17,43)

--
select *

from DimEmployee

where FirstName not in ('Guy' , 'Roberto' , 'Gail')
and DepartmentName not in ('Marketing' , 'Engineering')

order by DepartmentName


--Função Like - Buscar testos em consultas
--começa com and = like 'and%'
--termina com na = like '%na'
--tem em algum lugar no nome = like '%ja%'
--limitar caracteres = like '%ja_'

select *

from DimEmployee
where FirstName like '%na'

order by FirstName

select *

from DimEmployee
where FirstName like 'and%'

order by FirstName

select *

from DimEmployee
where FirstName like '%ja%'

order by FirstName

select *

from DimEmployee
where FirstName like '%ja_'

order by FirstName

--Não possui a letra ja - colocar not antes do like
select *

from DimEmployee
where FirstName NOT like '%ja_'

order by FirstName

--Group By - Agrupar dados da consulta
select
Title

from DimEmployee
group by Title

