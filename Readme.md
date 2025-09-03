# 📌 Sistema de Gestão de Oficina Mecânica  

## 📖 Descrição  
Este projeto tem como objetivo a modelagem e implementação de um **banco de dados relacional** para o gerenciamento de uma oficina mecânica.  

O sistema permite o cadastro de clientes, veículos, ordens de serviço, equipes de mecânicos, serviços realizados e peças utilizadas.  
O projeto contempla desde o **modelo conceitual (ER)** até a **implementação lógica em SQL**, além de consultas para análise e extração de informações.  

---

## 🏗️ Modelo Lógico  
O diagrama abaixo representa as entidades, atributos e relacionamentos do sistema:  

![Modelo Lógico da Oficina](oficina.png)  

---

## 📊 Perguntas que podem ser respondidas pelo banco de dados  
- Quais clientes estão cadastrados na oficina?  
- Quais veículos foram fabricados após determinado ano?  
- Qual o custo total de serviços em cada ordem de serviço?  
- Quais ordens de serviço foram abertas mais recentemente?  
- Quais equipes possuem mais de uma ordem de serviço?  
- Qual cliente possui determinado veículo e em quais ordens de serviço ele esteve envolvido?  

---

## 🚀 Tecnologias Utilizadas  
- **MySQL / MariaDB**  
- **MySQL Workbench** (modelagem do diagrama ER)  

---

## 📂 Estrutura do Repositório  
- `oficina.mwb` → Arquivo do MySQL Workbench (modelo conceitual).  
- `oficina.png` → Diagrama lógico da base de dados.  
- `script.sql` → Script de criação, inserção de dados e consultas SQL.  
- `README.md` → Documentação do projeto.  
