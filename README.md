# Qwen2.5-Coder 14B para Ollama — transferência offline

Modelo `qwen2.5-coder:14b` (Q4_K_M), baixado do [catálogo do Ollama](https://ollama.com/library/qwen2.5-coder:14b). Licença do modelo: Apache-2.0, incluída nos arquivos do Ollama.

O pacote tem **450 volumes de até 20 MB**, aproximadamente **9 GB no total**. Os volumes ficam nos anexos da [Release](https://github.com/Ana40/divisao-do-modelo-ollama/releases/tag/qwen2.5-coder-14b-20mb-v1). O histórico Git contém apenas instruções e o script de download.

## Testar uma parte na máquina de destino

Baixe [baixar-modelo.ps1](https://github.com/Ana40/divisao-do-modelo-ollama/releases/download/qwen2.5-coder-14b-20mb-v1/baixar-modelo.ps1) e execute no PowerShell:

```powershell
powershell -NoProfile -File .\baixar-modelo.ps1 -TestarUmaParte
```

Esse comando baixa apenas os primeiros 20 MB e confere o SHA256. Também é possível baixar [a primeira parte pelo navegador](https://github.com/Ana40/divisao-do-modelo-ollama/releases/download/qwen2.5-coder-14b-20mb-v1/qwen2.5-coder-14b-ollama.7z.001).

## Baixar tudo e restaurar

1. Execute `powershell -NoProfile -File .\baixar-modelo.ps1`. Se houver interrupção, execute novamente: partes já íntegras são aproveitadas. Cada parte é conferida por tamanho e SHA256.
2. Abra `qwen2.5-coder-14b-ollama.7z.001` no **7-Zip** e extraia para uma pasta separada. Todas as 450 partes devem estar juntas. O 7-Zip lê as demais automaticamente.
3. Tenha o Ollama instalado. O instalador não está incluído.
4. Na pasta extraída, execute `powershell -NoProfile -File .\restaurar.ps1`. O script reúne os arquivos internos e verifica os hashes originais do Ollama.
5. Abra o Ollama e execute `ollama run qwen2.5-coder:14b`. O modelo já estará local; não é necessário baixá-lo novamente.

Reserve cerca de **28 GB livres** se mantiver os volumes, a pasta extraída e o modelo instalado simultaneamente. A execução do modelo depende da RAM/GPU e do contexto configurado na outra máquina.

Se a empresa restringir scripts ou os endereços de download do GitHub, peça ao TI o procedimento autorizado. Não é preciso alterar permanentemente a política de execução.

## Download manual

Baixe todos os arquivos `qwen2.5-coder-14b-ollama.7z.001` até `.450` da Release para a mesma pasta, mantendo os nomes. Não use “Source code (zip)” para obter o modelo: esse ZIP contém somente os arquivos pequenos do repositório.

Os volumes de 20 MB formam um conjunto independente: não misture com os volumes anteriores de 500 MB.


## Instalador do Ollama para Windows

O instalador oficial v0.40.19 tambem esta disponivel em 98 partes de ate 20 MB, em uma Release separada. Veja [as instrucoes de instalacao](INSTALAR-OLLAMA.md).
