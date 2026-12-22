# Externe Ressourcen

# Prozess und Aufbau der Normalisierungen
## In Alma
Für jede externe Ressource muss ein Normalisierungsprozess `OBV_EXTR_XXX` in Alma konfiguriert sein, der maximal zwei Normalisierungen enthält:

- `OBV_EXTR_FLAG_XXX`, wobei XXX die jeweilige Ressource ist.
- `OBV_EXTR_XXX`, wobei XXX die jeweilige Normalisierung (`ag-kva`, `slsp`, `loc`, ...) ist

Die erste ist nur notwendig, wenn -- wie für die AG KVA -- eine Normalisierung für mehrere Quellen verwendet wird und man trotzdem wissen muss, woher der Datensatz stammt. Die anderen (SLSP, LC etc.) können ja nur eine Quelle haben und brauchen keine diesbezüglichen Weichen.

## XSLT
`OBV_EXTR_FLAG_XXX` fügt Metadaten ein, und `OBV_EXTR_XXX` macht die Normalisierung.

### `OBV_EXTR_FLAG_XXX`
```xml
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" expand-text="yes" version="3.0">
  <xsl:mode on-no-match="shallow-copy" />
  <xsl:template match="record">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*" />
      <datafield tag="MOD" ind1=" " ind2=" ">
        <subfield code="I">DE-101</subfield>
      </datafield>
      <datafield tag="SRC" ind1=" " ind2=" ">
        <subfield code="S">extr</subfield>
      </datafield>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
```

In `MOD` kommt der ISIL der jeweiligen Quelle (im Beispiel DE-101), der Rest bleibt gleich. Diese Daten werden von der nachfolgenden Normalisierung aufgegriffen, um `040` zu befüllen, Weichen zu stellen etc.

### `OBV_EXTR_XXX`
Die eigentlichen Normalisierungen. Sie alle erben von `common/common.xsl`, was sie importieren (nicht `xsl:include`, damit Regeln überschrieben werden können). SLSP und SNB erben wiederum von `ag-kva/ag-kva.xsl`.

### TODO `OBV_EXTR_XXX_OAI`

# Konfig-Checklist
## PSB
- [x] BVB DE-604
    - [x] `OBV_EXTR_FLAG_BVB`
    - [x] `OBV_EXTR_AG-KVA`
- [x] DNB DE-101
    - [x] `OBV_EXTR_FLAG_DNB`
    - [x] `OBV_EXTR_AG-KVA` 
- [x] HBZ DE-605
    - [x] `OBV_EXTR_FLAG_HBZ`
    - [x] `OBV_EXTR_AG-KVA`
- [x] HeBIS DE-603
    - [x] `OBV_EXTR_FLAG_HeBIS`
    - [x] `OBV_EXTR_AG-KVA`
- [x] K10plus DE-627
    - [x] `OBV_EXTR_FLAG_K10plus`
    - [x] `OBV_EXTR_AG-KVA`
- [x] ZDB DE-600
    - [x] `OBV_EXTR_FLAG_ZDB`
    - [x] `OBV_EXTR_AG-KVA`
- [ ] LC US-dlc (sic!)
    - [ ] `OBV_EXTR_FLAG_LC`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] SLSP CH-ZuSLS
    - [ ] `OBV_EXTR_FLAG_SLSP`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] SNB CH-000001-5
    - [ ] `OBV_EXTR_FLAG_SNB`
    - [ ] `OBV_EXTR_AG-KVA`
## PROD
- [ ] BVB DE-604
    - [ ] `OBV_EXTR_FLAG_BVB`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] DNB DE-101
    - [ ] `OBV_EXTR_FLAG_DNB`
    - [ ] `OBV_EXTR_AG-KVA` 
- [ ] HBZ DE-605
    - [ ] `OBV_EXTR_FLAG_HBZ`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] HeBIS DE-603
    - [ ] `OBV_EXTR_FLAG_HeBIS`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] K10plus DE-627
    - [ ] `OBV_EXTR_FLAG_K10plus`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] ZDB DE-600
    - [ ] `OBV_EXTR_FLAG_ZDB`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] LC US-DLC
    - [ ] `OBV_EXTR_FLAG_LC`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] SLSP CH-ZuSLS
    - [ ] `OBV_EXTR_FLAG_SLSP`
    - [ ] `OBV_EXTR_AG-KVA`
- [ ] SNB CH-000001-5
    - [ ] `OBV_EXTR_FLAG_SNB`
    - [ ] `OBV_EXTR_AG-KVA`
