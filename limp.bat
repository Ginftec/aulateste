echo off
title Avaliacao e Manutencao do PC
color 0A

::: echo 1. LIMPANDO ARQUIVOS TEMPORARIOS DO SISTEMA

::: limpar arquivos temporários no Windows
::: (/q: silencioso) (/f: Força a exclusão) (/s: Exclui o conteúdo das pastas)
::: C:\Users\UsuarioIVM\AppData\Local\Temp
del /q /f /s %TEMP%\*
::: Forçar a exclusão de todos os arquivos temporários do sistema
del /q /f /s C:\Windows\Temp\*

::: Forçada a exclusão e silenciosa, todo o conteúdo do diretório C:\Windows\Prefetch. 
del /q /f /s C:\Windows\Prefetch\*

::: echo 2. VERIFICANDO A INTEGRIDADE DOS ARQUIVOS

::: Verifica e repara automaticamente arquivos de sistema corrompidos ou ausentes
sfc /scannow

::: echo 3. ESCANEANDO DISCO EM BUSCA DE ERROS

::: Executa uma verificação profunda na unidade C:.
::: (/f localiza setores defeituosos) (/r recuperando dados legíveis sempre que possível). 
echo S | chkdsk C: /f /r

::: echo PROCESSO CONCLUIDO! REINICIE SEU PC.
