# Auditoria parcial de licença e proveniência — fontes Samsung A125M

Este documento reúne duas auditorias parciais dos arquivos de código-fonte
importados para o porte do Galaxy A12. Ele não cobre automaticamente todos os
arquivos da árvore e não é uma relicença nem substitui os cabeçalhos
dos arquivos. Os avisos de copyright e as licenças originais continuam sendo
os termos aplicáveis.

## Origem de referência

Os arquivos foram comparados com o pacote de código aberto Samsung do modelo
`SM-A125M_LATIN_QQ`, especialmente `Kernel.tar.gz`, obtido pelo Samsung Open
Source Release Center. A cópia local usada na auditoria está em
`a12-work/samsung-oss/SM-A125M_LATIN_QQ/zip/Kernel.tar.gz`.

Também foi considerada a árvore intermediária do GitHub (`gta7lite`/`nhansp`).
O histórico dessa árvore contém importações amplas; portanto, o autor de um
commit de importação não deve ser tratado como autor de cada arquivo. Os
créditos continuam sendo os dos cabeçalhos e das fontes originais.

## Conjunto GPL identificado — 355 arquivos

Dos 408 arquivos de código-fonte que tinham o mesmo caminho no snapshot
Samsung, foram classificados:

| Classificação | Quantidade |
|---|---:|
| `GPL-2.0` explícito via SPDX | 221 |
| GPL indicada por cabeçalho textual, sem SPDX | 114 |
| `GPL-2.0+` | 16 |
| `GPL-2.0 WITH Linux-syscall-note` | 3 |
| `GPL-2.0-or-later` | 1 |
| **Total tratado neste conjunto** | **355** |

Além da coincidência de caminho, 199 desses arquivos são byte a byte idênticos
ao snapshot Samsung. Os demais possuem código equivalente com alterações
locais. Essa comparação é evidência de origem, não substitui a análise dos
direitos autorais; os avisos originais continuam valendo.

## Arquivos Samsung A125M adicionais — 51 arquivos

Os 51 arquivos que estavam fora da auditoria GPL anterior foram comparados
byte a byte com a árvore de kernel de fábrica do Galaxy A125M:

```text
a12-work/sources/samsung-a12/kernel-oss-A125M/
```

Resultado: **51 de 51 arquivos são idênticos** aos arquivos correspondentes da
árvore de fábrica. A árvore de referência contém `COPYING` e a estrutura de
licenças do kernel Linux. A ausência de SPDX em um arquivo individual não deve
ser interpretada como uma licença nova; os cabeçalhos existentes e a licença
geral da árvore devem ser preservados.

Os grupos analisados foram:

- 17 device trees Samsung/MediaTek;
- 19 arquivos de câmera, EEPROM, OTP e configuração `imgsensor`;
- 10 drivers auxiliares de bateria, fingerprint, MUIC e segurança;
- 5 headers Samsung/MediaTek.

## Licenças e arquivos necessários

Os textos necessários já estão presentes nesta árvore e não foram recriados
nem substituídos:

- `COPYING`;
- `LICENSES/preferred/GPL-2.0`;
- `LICENSES/exceptions/Linux-syscall-note`;
- `Documentation/process/license-rules.rst`.

## Regras de redistribuição

Para os 355 arquivos GPL e os 51 arquivos Samsung A125M:

1. preservar todos os cabeçalhos SPDX, copyrights e nomes dos autores;
2. manter cada arquivo sob a licença indicada originalmente;
3. não inserir uma licença inventada em arquivos sem SPDX;
4. creditar Samsung, MediaTek e os autores indicados nos arquivos;
5. indicar a árvore de fábrica A125M como fonte de proveniência quando aplicável;
6. publicar o código-fonte correspondente ao kernel efetivamente compilado,
   incluindo configurações, scripts e modificações do projeto;
7. identificar separadamente as alterações feitas pelo NascostoAndroid;
8. manter este registro e os textos de licença junto da árvore publicada.

Esta auditoria confirma a origem e a classificação dos arquivos analisados,
mas não altera os termos das licenças nem substitui a documentação final da
publicação. Antes de distribuir uma ROM binária, ainda é necessário publicar o
commit exato usado na compilação, o link permanente para o código-fonte
correspondente, os créditos e a lista de modificações.
