# Monitor COM

Monitor simples em PowerShell para acompanhar portas seriais COM no Windows.

## Objetivo

Este projeto foi criado para ajudar em testes de bancada com equipamentos que usam comunicação serial, como:

- CLPs
- conversores USB-RS232
- conversores USB-RS485
- rádios seriais
- módulos industriais
- adaptadores CH340/FTDI/Prolific

Ele mostra rapidamente quais portas COM estão ativas e destaca a última porta conectada durante a sessão.

## Funcionalidades

- Lista portas COM ativas no Windows
- Oculta portas desconhecidas ou duplicadas
- Mostra a última COM conectada
- Atualiza automaticamente a cada 1 segundo
- Cria atalho na Área de Trabalho
- Roda direto em PowerShell, sem instalação pesada

## Como executar

Pelo atalho criado na Área de Trabalho:

```text
Monitor COM
Ou diretamente pelo PowerShell:

powershell -NoExit -ExecutionPolicy Bypass -File .\monitor_com.ps1
Estrutura do projeto
MonitorCOM/
├── monitor_com.ps1
├── Abrir Monitor COM.bat
├── README.md
└── .gitignore
Uso típico
Abra o Monitor COM.
Conecte um conversor USB-serial.
Observe qual porta COM apareceu.
Use essa porta no HIstudio, Modbus Poll, ModRSsim, Arduino IDE ou outro software serial.

Exemplo:

Ultima COM conectada nesta sessao: COM6
Requisitos
Windows
PowerShell 5.1 ou superior
Permissão para executar scripts PowerShell
Versão atual

v0.1.0

Próximas melhorias possíveis
Registrar log de conexão e desconexão
Mostrar fabricante/VID/PID do dispositivo
Exportar relatório
Criar interface gráfica simples
Adicionar alerta sonoro quando nova COM for conectada
Autor

Atson Melo
