# Relatório de Projeto: Sistema de Gerenciamento de Entregas por Drones
**Candidato(a):** Pablo Tinte
**Vaga:** Estágio em Dados - dti digital
**Data:** 31 de agosto de 2025

## 1. Sumário Executivo
Este documento apresenta a solução desenvolvida para o case de gerenciamento de uma frota de drones de entrega. A proposta consiste em um sistema integrado que não apenas gerencia as operações do dia a dia, mas também fornece uma base sólida para a tomada de decisões estratégicas através da análise de dados. A solução inclui um modelo de dados robusto, um algoritmo de alocação eficiente e um protótipo funcional na forma de um dashboard operacional interativo.

## 2. Entendimento do Desafio
A startup de logística necessita de um sistema para gerenciar sua frota de drones, orquestrando entregas de forma eficiente e respeitando as seguintes regras de negócio:
- Capacidade de Carga: Cada drone possui um limite de peso que pode transportar.
- Autonomia de Voo: Cada drone possui uma distância máxima que pode percorrer.
- Prioridade de Entrega: As entregas devem ser tratadas com diferentes níveis de urgência.

## 3. Arquitetura da Solução Proposta
Três camadas: Frontend (dashboard), Backend (algoritmo de alocação) e Database (PostgreSQL sugerido).

## 4. Algoritmo de Alocação
Fila priorizada por prioridade e data; validação de capacidade, autonomia e bateria; alocação do primeiro drone elegível; pós-voo atualiza bateria, km e SLA.

## 5. Diferenciais e próximos passos
- BI e métricas, otimização de rotas (VRP/TSP), manutenção preditiva com ML, zonas de exclusão e janelas de entrega.
