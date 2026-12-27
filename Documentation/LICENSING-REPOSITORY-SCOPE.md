# Escopo da auditoria de licenças do repositório

## Situação atual

Esta árvore contém **78.229 arquivos versionados**. Os documentos de auditoria
específicos atualmente disponíveis cobrem 355 arquivos GPL identificáveis e 51
arquivos idênticos à árvore Samsung A125M, totalizando 406 arquivos analisados
nesses dois conjuntos. Eles não representam a árvore inteira.

O restante inclui, entre outras categorias:

- código upstream do Linux 4.19.325;
- código Samsung e MediaTek fora dos dois conjuntos já auditados;
- arquivos modificados pela árvore intermediária do A12;
- device trees, scripts, ferramentas host e arquivos de configuração;
- documentação, exemplos e testes;
- arquivos gerados, pré-compilados ou binários;
- arquivos sem marcador SPDX ou sem cabeçalho de copyright.

## Regra de publicação

Até a conclusão de um inventário arquivo a arquivo, a árvore inteira não deve
ser descrita como “100% auditada” ou “100% redistribuível”. A classificação de
um subconjunto não autoriza automaticamente os arquivos restantes.

## Inventário necessário

Para cada arquivo versionado, a auditoria completa deve registrar:

1. caminho e tipo de arquivo;
2. licença SPDX ou licença textual encontrada;
3. copyright e autores presentes;
4. origem provável (Linux upstream, Samsung/MediaTek, AOSP ou modificação
   local);
5. se há código-fonte correspondente quando o arquivo é gerado ou binário;
6. obrigações específicas para redistribuição;
7. estado: aprovado, aprovado com obrigações, pendente ou excluído.

Os relatórios `LICENSING-SOURCES-AUDIT.md`, `LICENSING-UFDT.md` e
`LICENSING-VALHALL.md` são evidências parciais dentro desse inventário; não
substituem a análise dos demais arquivos.
