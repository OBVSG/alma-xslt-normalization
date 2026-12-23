<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:utils="https://share.obvsg.at/xml/xsl/utils"
                xmlns:mrclib="https://share.obvsg.at/xml/xsl/mrclib"
                exclude-result-prefixes="xs utils mrclib"
                expand-text="yes"
                version="3.0">

  <!--doc:global
      Transformationen für die SRU-Importe aus den Verbünden der AG KVA.

      Templates und mode declaration für `sort` sind über `common.xsl` importiert.
      @title Import AG KVA
  -->

  <!--~doc:stylesheet
      Transformationen für die SRU-Importe aus den Verbünden der AG KVA.
      @title external-resources/ag-kva/ag-kva.xsl
  -->

  <xsl:mode on-no-match="shallow-copy" />

  <xsl:import href="../../utils/utils.xsl" />
  <xsl:import href="../common/common.xsl" />

  <!--
      Einstiegspunkt für die Transformation. Von hier werden die anderen
      Templates aufgerufen und der ISIL in `9704#$$b` geschrieben.

      Das Ergebnis wird in eine Variable gespeichert, die wiederum im Mode
      `sort` transformiert wird, was dann das endgültige Resultat bildet.
  -->
  <xsl:template match="record">
    <xsl:variable name="meta" select="utils:collect-metadata(.)" />
    <xsl:variable name="transformedFields" as="node()*">
      <xsl:apply-templates>
        <xsl:with-param name="meta" select="$meta" tunnel="yes" />
      </xsl:apply-templates>
      <xsl:if test="not(controlfield[@tag='007'])">
        <xsl:call-template name="create007" />
      </xsl:if>
      <xsl:if test="not(datafield[@tag='041'])">
        <datafield tag="041" ind1=" " ind2=" ">
          <subfield code="a"></subfield>
        </datafield>
      </xsl:if>
      <datafield tag="970" ind1="4" ind2=" ">
        <subfield code="b">{if ($meta('isil')) then $meta('isil') else 'DE-599'}</subfield>
      </datafield>
    </xsl:variable>

    <record>
      <xsl:apply-templates select="$transformedFields" mode="sort">
        <xsl:with-param name="transformedFields"
                        select="$transformedFields" as="item()*" tunnel="yes" />
        <xsl:sort select="@tag" />
      </xsl:apply-templates>
    </record>
  </xsl:template>

  <!--
      9er Felder lt. AG-KVA-Übereinkunft löschen.

      Hier werden auch `531` und `561` gelöscht, obwohl es kein 9er-Feld ist.
      @_marcFields 029 039 049 097 099 361 519 259 561 590 591
  -->
  <xsl:template match="datafield[@tag=('029', '039', '049', '090', '097', '099', '259', '361', '519', '561', '589', '590', '591')]" />

  <!--
      9er-Subfelder lt. AG-KVA-Übereinkunft löschen.
      @_marcFields 024 028 084 502
  -->
  <xsl:template match="datafield[@tag=('020', '024', '028', '084', '502')]/subfield[@code='9']" />

  <!--
      Entferne `$$2gnd` aus Feldern, wo es nicht notwendig ist.
      @_marcFields 1XX 100 110 111 130 240 7XX 700 710 711 730 751 8XX 800 810 830
  -->
  <xsl:template match="datafield[@tag=('100', '110', '111', '130', '240',
                       '700', '710', '711', '730', '751')
                       ]/subfield[@code='2'][.='gnd']" />

  <!--
      Entferne `$$0` aus 1XX, 240, 7XX, wenn es keine GND-Nummer enthält.
      @_marcFields 1XX 100 110 111 130 240 7XX 700 710 711 730 751 8XX 800 810 830
  -->
  <xsl:template match="datafield[matches(@tag, '^[1267]')]/subfield[@code='0'][not(starts-with(., '(DE-588)'))]" />
  <!--
      Setze beim BVB `LDR/06=a`, wenn es sich um ein E-Book handelt. Der BVB codiert E-Books mit `LDR/06=m`.
      @_marcFields leader
  -->
  <xsl:template match="leader[substring(., 7, 1) eq 'm']">
    <xsl:variable name="isBvbEbook"
                  select="../controlfield[@tag='003'][.='DE-604']
                          and ../controlfield[@tag='008'][substring(., 24, 1) eq 'o']
                          and ../datafield[@tag='336'][subfield[@code='b'][.='txt']]" />
    <leader>{if ($isBvbEbook) then mrclib:replace-control-substring(., 6, 6, 'a') else .}</leader>
  </xsl:template>

  <!--
      Bearbeite `024` mit einer Nummer aus VD16, VD17 oder VD18.

      Aus `0248#$$aVD16 F 2099` soll `0247#$$aF 2099$$2vd16` werden. Für die
      beiden andere Verzeichnisse analog.
      @_marcFields 024
  -->
  <xsl:template match="datafield[@tag='024'][subfield[@code='a'][matches(., '^VD1[678] ?')]]">
    <xsl:variable name="vd"
                  select="substring(subfield[@code='a'][1], 1, 4) => lower-case()" />
    <datafield tag="024" ind1="7" ind2=" ">
      <subfield code="a">{substring(subfield[@code='a'][1], 6)}</subfield>
      <subfield code="2">{$vd}</subfield>
    </datafield>
  </xsl:template>

  <!--
      Wenn `LDR/06=c` und `028/@ind1`="5", setze `028/@ind1` auf "3".
      @_marcFields 028
  -->
  <xsl:template match="datafield[@tag='028'][@ind1='5']/@ind1">
    <xsl:attribute name="ind1">3</xsl:attribute>
  </xsl:template>

  <!--
      Erzeuge `035` aus `016$$2DE-600`
      @_marcField 016 035
  -->
  <xsl:template match="datafield[@tag='016'][subfield[@code='2'][.='DE-600']]">
    <xsl:call-template name="utils:shallow-copy" />
    <xsl:if
      test="not(../datafield[@tag='035'][subfield[@code='a'][starts-with(., '(DE-600)')]])">
      <datafield tag="035" ind1=" " ind2=" ">
        <subfield code="a">(DE-600){subfield[@code='a']}</subfield>
      </datafield>
    </xsl:if>
  </xsl:template>

  <!--
      `084` mit `$$2fid` löschen
      @_marcFields 084
  -->
  <xsl:template match="datafield[@tag='084'][subfield[@code='2'][.='fid']]" />

  <!--
      Verschiebe `082` und `083` nach `084`.

      Es handelt sich hier um die Fachgruppe der DNB, die früher immer in 084
      geliefert wurde. Damit das konsistent bleibt, verschieben wir sie in `084`
      und ändern `$$2` auf 'sdnb' (eigenes Template). Im Export werden diese
      wieder in `082` geliefert.

      @_marcFields 082 083 084
  -->
  <xsl:template match="datafield[@tag=('082', '083')][subfield[@code='2'][ends-with(., 'sdnb')]]">
    <datafield tag="084" ind1=" " ind2=" ">
      <xsl:apply-templates />
    </datafield>
  </xsl:template>

  <!--
      Ändere `082/083$$22\dsdnb` auf 'sdnb'.

      Wird vom Template oben aufgerufen, daher wird das dann `084$$2sdnb`.
      @_ 082 083 084
  -->
  <xsl:template match="datafield[@tag=('082', '083')]/subfield[@code='2'][matches(., '^2\dsdnb')]">
    <subfield code="2">sdnb</subfield>
  </xsl:template>

  <!--
      Setze `082 ind2` auf '4', wenn `$$2.*ger`.
      @_marcFields 082
  -->
  <xsl:template match="datafield[@tag='082'][subfield[@code='2'][ends-with(., 'ger')]]/@ind2">
    <xsl:attribute name="ind2">4</xsl:attribute>
  </xsl:template>

  <!--
      Entferne `082$$8`. Enthält Referenz zu analytischer Dewey in 085, die entfernt wird.
      @_marcFields 082
  -->
  <xsl:template match="datafield[@tag='082']/subfield[@code='8']" />

  <!--
      Entferne `085` (analytische Dewey).
      @_marcFields 085
  -->
  <xsl:template match="datafield[@tag='085']" />

  <!--
      Erstelle je ein Feld `084` für jedes wiederholte `$$a` bei `$$2rvk`.
      @_marcFields 084
  -->
  <xsl:template match="datafield[@tag='084'][subfield[@code='2'][.='rvk']]">
    <xsl:for-each select="subfield[@code='a']">
      <datafield tag="084" ind1=" " ind2=" ">
        <subfield code="a">{.}</subfield>
        <subfield code="2">rvk</subfield>
      </datafield>
    </xsl:for-each>
  </xsl:template>

  <!--
      Entferne `240$$l` wenn es ein `$$0` gibt.
      @_marcFields 240
  -->
  <xsl:template match="datafield[@tag='240'][subfield[@code='0']]/subfield[@code='l']" />

  <!--
      Verschiebe eine Verantwortlichkeitsangabe nach " / " in `249$$b` nach `$$c`
      @_marcFields 249
  -->
  <xsl:template match="datafield[@tag='249'][subfield[@code='b'][contains(., ' / ')]]">
    <xsl:copy>
      <xsl:apply-templates select="@*" />
      <xsl:apply-templates select="subfield[@code='a']" />
      <subfield code="b">{substring-before(subfield[@code="b"][1], " / ")}</subfield>
      <subfield code="c">{substring-after(subfield[@code="b"][1], " / ")}</subfield>
      <xsl:apply-templates select="subfield[not(@code=('a', 'b'))]" />
    </xsl:copy>
  </xsl:template>

  <!--
      Korrigiere `264 ind1` auf `#`, wenn es sich nicht um eine fortlaufende Ressource handelt.

      @_marcFields 264
  -->
  <xsl:template match="datafield[@tag='264']/@ind1[. ne ' '][not(../../leader[matches(., '^.{7}[sia]')]) and not(../../leader[matches(., '^.{19}[a]')])]">
    <xsl:attribute name="ind1" select="' '" />
  </xsl:template>

  <!--
      Entferne `655#7$$0` bzw. `348##$$0`, wenn es keine GND-Nummer enthält.
      @_marcFields 348 655
  -->
  <xsl:template match="datafield[@tag=('348', '655')]/subfield[@code='0'][not(starts-with(., '(DE-588)'))]" />

  <!--
      Ändere `504` auf `520` wenn aus GBV.
      @_marcFields 504 520
  -->
  <xsl:template match="datafield[@tag='504'][../controlfield[@tag='003'][.='DE-601']]/@tag">
    <xsl:attribute name="tag">520</xsl:attribute>
  </xsl:template>

  <!--
      6XX löschen, wenn es eine 689 mit derselben GND-Nummer gibt.
      @_marcFields 6XX
  -->
  <xsl:template match="datafield[starts-with(@tag, '6')][not(@tag=('655', '689'))][subfield[@code='2'][.='gnd']]">
    <xsl:variable name="has689WithSameId"
                  select="let $gndid := subfield[@code='0']
                          return exists(../datafield[@tag='689'][subfield[@code='0'][.=$gndid]])" />
    <xsl:if test="not($has689WithSameId)">
      <xsl:copy>
        <xsl:apply-templates select="node()|@*" />
      </xsl:copy>
    </xsl:if>
  </xsl:template>

  <!--
      Entferne Text bis einschließlich dem ersten ": " aus `653$$a`.

      Sehr DNB-spezifisch. Vielleicht prüfen?
      @_marcFields 653
  -->
  <xsl:template match="datafield[@tag='653']/subfield[@code='a'][contains(., ': ')]">
    <subfield code="a">{substring-after(., ': ')}</subfield>
  </xsl:template>

  <!--
      Filtere unerwünsche Werte in `653$$a`.
      @_marcFields 653
  -->
  <xsl:variable name="antipatterns653Sfa"
                select="('[Rr]abatt|[Hh]ardcover|[Ss]oftcover|[Tt]aschenb[uü]ch|[Pp]aperback|[Nn]euerscheinung|[Pp]roduktgruppe|[Nn]onbook',
                        '(^| )[Ee]-?[Bb]ook',
                        '^\)',
                        '^\(',
                        '^[A-Z]{3}[0-9]{4}',
                        '^[0-9]{4}:',
                        '^[0-9]{2}\.[0-9][0-9\.]+:',
                        '^ ?([A-Za-z]+)?[Bb]uch( |$)')" />

  <xsl:template match="datafield[@tag='653']/subfield[@code='a']
                                                     [let $self := .
                                                     return ($antipatterns653Sfa ! matches($self, .)) = true()]"
                priority="1" />

  <!--
      Entferne alle 653, außer den ersten 20.
      @_marcFields 653
  -->
  <!-- <xsl:template match="datafield[@tag='653'][count(preceding-sibling::datafield[@tag='653']) gt 20]" /> -->
  <xsl:template match="datafield[@tag='653'][position() gt 20]" />

  <!--
      Entferne `$$B` `$$C` und `$$2gnd` aus `689`.
      @_marcFields 689
  -->
  <xsl:template match="datafield[@tag='689']/subfield[@code=('B', 'C') or (@code='2' and .='gnd')]" />

  <!--
      Dedupliziere wiederholte `$$5DE-101` in `689`.
      @_marcFields 689
  -->
  <xsl:template match="datafield[@tag='689'][@ind2=' ']/subfield[@code='5'][.='DE-101'][preceding-sibling::subfield[@code='5'][.='DE-101']]" />

  <!--
      Bearbeite `689$$Du`.

      Nach unserer Konvention, sollte `$$D` bei Werken dem Entitätstyp lt. `1XX`
      im Normdatensatz entsprechen. Das liefern nicht alle so.

      Nachdem wir hier nicht in der GND nachsehen können, welches `1XX` im Normdatensatz
      vorliegt, gehen wir mit einer 90%-Heuristik vor:

      - `$$a` enthält ein Komma oder es gibt ein `$$d`: Person (`$$Dp`)
      - sonst Körperschaft (`$$Db`)

      Es ist uns klar, dass wir hier eine gewisse Unschärfe haben und Werktitel unter Veranstaltungen
      wohl meist `$$Dp` bekommen werden (weil sie ein `$$d` haben), oder auch Körperschaften ein Komma
      im Namen haben können, etc. Das nehmen wir in Kauf.
      @_marcFields 689
  -->
  <xsl:template match="datafield[@tag='689'][subfield[@code='t']]/subfield[@code='D'][.='u']">
    <xsl:choose>
      <xsl:when test="../subfield[@code='a'][contains(., ', ')] or ../subfield[@code='d']">
        <subfield code="D">p</subfield>
      </xsl:when>
      <xsl:otherwise>
        <subfield code="D">b</subfield>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!--
      Setze `751ind2` auf ' '.

      Irgendwann ist wohl aus dem BVB einmal ind2=7 gekommen. Das scheint jetzt
      (18.12.2026) nicht mehr der Fall zu sein. Aber sicher ist sicher.
      @_marcFields 751
  -->
  <xsl:template match="datafield[@tag='751']/@ind2">
    <xsl:attribute name="ind2" select="' '" />
  </xsl:template>

  <!--
      Entferne `880` ohne `$$6`.
      @_marcFields 880
  -->
  <xsl:template match="datafield[@tag='880'][not(subfield[@code='6'])]" />

  <!--
      Verschiebe Information von `889 $$w` nach `9704#$$aZDB-Verlierersatz; Gewinnersatz: {889##$$w}`.

      Gilt nur für ZDB-Datensätze. Sollte das woanders herkommen, wird das Feld ignoriert.
      @_marcFields 889 970
  -->
  <xsl:template match="datafield[@tag='889'][subfield[@code='w']]">
    <xsl:param name="meta" tunnel="yes" />
    <xsl:if test="$meta('isil') eq 'DE-600'">
      <datafield tag="970" ind1="4" ind2=" ">
        <subfield code="a">ZDB-Verlierersatz; Gewinnersatz: {subfield[@code='w']}</subfield>
      </datafield>
    </xsl:if>
  </xsl:template>

  <!--
      Entferne alle `9XX` außer `912`, `930-934`.
      @_marcFields 9XX
  -->
  <xsl:template match="datafield[starts-with(@tag, '9')]">
    <xsl:if test="@tag = '912' or (@tag = ('930', '931', '932', '933', '934') and ../datafield[@tag='016'][subfield[@code='2'][.='DE-600']])">
      <xsl:sequence select="." />
    </xsl:if>
  </xsl:template>

</xsl:stylesheet>
