# Inventário de Hardware

Script PowerShell para coletar informações de hardware e sistema operacional do computador e gerar um relatório JSON.

## Informações coletadas
- Fabricante, modelo, domínio e memória RAM total.
- Versão e compilação do Windows.
- BIOS.
- Processador e núcleos.
- Módulos de memória.
- Discos físicos e volumes.
- Configuração de rede, endereços IPv4, gateway e DNS.

## Requisitos
- Windows 10/11 ou Windows Server.
- Windows PowerShell 5.1 ou superior.
- Permissão para consultar informações WMI/CIM e configuração de rede.

## Como executar
Abra o PowerShell na pasta do projeto e execute:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\Inventario-Hardware.ps1
```

## Relatórios
O arquivo JSON será salvo em `C:\TIToolkit\Reports`, com nome contendo o computador e a data/hora da coleta.

O script apenas consulta informações; não altera configurações do equipamento.
