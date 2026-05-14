# Monitor COM

Monitor simples em PowerShell para acompanhar portas seriais COM no Windows.

## Funções

- Lista portas COM ativas
- Oculta portas duplicadas/desconhecidas
- Mostra a última COM conectada na sessão
- Atualiza automaticamente a cada 1 segundo

## Como executar

Execute o atalho criado na Área de Trabalho ou rode:

```powershell
powershell -NoExit -ExecutionPolicy Bypass -File .\monitor_com.ps1
