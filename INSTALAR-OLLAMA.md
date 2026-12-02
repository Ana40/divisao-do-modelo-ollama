# Instalador do Ollama para Windows em partes

Versão **v0.40.19**, obtida na [Release oficial do Ollama](https://github.com/ollama/ollama/releases/tag/v0.40.19). Este pacote contém o instalador original, a licença MIT e a indicação de origem. Não inclui modelos de IA.

[Baixar os arquivos da Release](https://github.com/Ana40/divisao-do-modelo-ollama/releases/tag/ollama-windows-v0.40.19-20mb).

São **98 volumes de até 20 MB**, aproximadamente 1,95 GB no total. Use uma pasta separada dos arquivos do modelo Qwen.

## Na outra máquina

1. Baixe [baixar-instalador-ollama.ps1](https://github.com/Ana40/divisao-do-modelo-ollama/releases/download/ollama-windows-v0.40.19-20mb/baixar-instalador-ollama.ps1).
2. Abra o PowerShell na pasta em que salvou o script e teste uma parte:

   ```powershell
   powershell -NoProfile -File .\baixar-instalador-ollama.ps1 -TestarUmaParte
   ```

3. Se funcionar, baixe o restante:

   ```powershell
   powershell -NoProfile -File .\baixar-instalador-ollama.ps1
   ```

   Se interromper, execute novamente: partes já verificadas são aproveitadas.

4. Entre na subpasta `ollama-instalador`. No 7-Zip, abra **OllamaSetup-v0.40.19.7z.001** e extraia para uma pasta separada. Todas as 98 partes precisam estar juntas, com seus nomes originais.
5. Na pasta extraída, execute **OllamaSetup.exe** e siga o instalador.
6. Abra um terminal novo e confira:

   ```powershell
   ollama --version
   ollama list
   ```

Se a política da empresa impedir scripts ou a instalação, siga o procedimento autorizado pelo TI.

O instalador tem cerca de 1,95 GB. Mantenha espaço para os volumes, a cópia extraída e a instalação do aplicativo. A compatibilidade de Windows/GPU deve ser conferida na [documentação oficial](https://docs.ollama.com/windows).

## Integridade e origem

O script verifica o tamanho e SHA256 de cada volume. O arquivo completo foi conferido com o SHA256 publicado na Release oficial:

```text
8b5714e2516809bd8b95d136d42846df2d98b87df514cd5508eb69b5e5f43143
```

Opcionalmente, confira o instalador extraído:

```powershell
Get-FileHash .\OllamaSetup.exe -Algorithm SHA256
```

Os modelos de IA são transferidos separadamente. Se o Ollama já estiver instalado e funcionando, este instalador pode ser desnecessário.
