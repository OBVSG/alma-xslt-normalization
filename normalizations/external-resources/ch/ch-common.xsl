<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:map="http://www.w3.org/2005/xpath-functions/map"
                xmlns:utils="https://share.obvsg.at/xml/xsl/utils"
                xmlns:mrclib="https://share.obvsg.at/xml/xsl/mrclib"
                exclude-result-prefixes="xs utils mrclib"
                expand-text="yes"
                version="3.0">

  <!--~doc:global
      Gemeinsame Transformationen für den Import aus der Schweizerischen Nationalbibliothek
      und der Swiss Library Service Platform.

      Dieses Stylesheet basiert auf `ag-kva.xsl`.
      @title: CH Common
  -->

  <!--~doc:stylesheet
      Transformationen für den Import aus der Swiss Library Service Platform.
      @title: external-resources/ch/ch-common.xsl
  -->

  <xsl:mode on-no-match="shallow-copy" />

  <xsl:import href="../ag-kva/ag-kva.xsl" />
  <xsl:include href="348_655.xsl" />

  <!--
      Generiere eine EKI in `035` aus `001` des Quelldatensatzes. Weder SLSP
      noch NB liefern eine, also machen wir eine.
  -->
  <xsl:template match="controlfield[@tag='001']">
    <xsl:param name="meta" tunnel="yes" />
    <xsl:variable name="ekiPrfx" select="if ($meta('isil') eq 'CH-ZuSLS') then 'SLS' else 'SNB'" />
    <datafield tag="035" ind1=" " ind2=" ">
      <subfield code="a">(DE-599){$ekiPrfx}{.}</subfield>
    </datafield>
  </xsl:template>

 <!--
      Entferne ID-Nummern, die nicht auf die GND verweisen aus `1XX` und `7XX`.
      @_marcFields 100 110 111 130 700 710 711 730
  -->
  <xsl:template match="datafield[@tag=('100', '110', '111', '130', '700', '710', '711', '730')]/subfield[@code='0'][not(starts-with(., '(DE-588)'))]" />

  <!--
      Entferne `024` wenn `$$a` 'permalink.snl.ch' enthält.
      @_marcFields 024
  -->
  <xsl:template match="datafield[@tag='024'][subfield[@code='a'][contains(., 'permalink.snl.ch')]]" />

  <!--
      Entferne `035`, wenn sie keine EKI, OCLC-Nummer oder ZDB-ID enthält.
      @_marcFields 035
  -->
  <xsl:template match="datafield[@tag='035'][not(subfield[@code='a'][matches(., '^\((DE-599|OCoLC|DE-600)\)')])]" />

  <!--
      Entferne alle außer dem ersten `$$e` aus `040`.
      @_marcFields 040
  -->
  <xsl:template match="datafield[@tag='040']/subfield[@code='e'][preceding-sibling::subfield[@code='e']]" />

  <!--
      Verschiebe `260` in `264`. Subfelder `abc` kommen in `264X1`, Subfelder `efg` in `264X3`.
      `ind1` wird übernommen.
      @_marcFields 260 264
  -->
  <xsl:template match="datafield[@tag='260']">
    <xsl:variable name="subfieldMapping"
                  select="map{'e': 'a', 'f': 'b', 'g': 'c'}"/>
    <xsl:if test="subfield[@code=('a', 'b', 'c')]">
      <datafield tag="264" ind1="{@ind1}" ind2="1">
        <xsl:sequence select="subfield[@code=('a', 'b', 'c', '3')]" />
      </datafield>
    </xsl:if>
    <xsl:if test="subfield[@code=('e', 'f', 'g')]">
      <datafield tag="264" ind1="{@ind1}" ind2="3">
        <xsl:for-each select="subfield[@code=('e', 'f', 'g')]">
          <subfield code="{$subfieldMapping(@code)}">{.}</subfield>
        </xsl:for-each>
        <xsl:sequence select="subfield[@code='3']" />
      </datafield>
    </xsl:if>
  </xsl:template>

  <!--
      Verschiebe `588` nach `500`. Ignoriere alle Subfelder außer `$$a`.
      @_marcFields 588 500
  -->
  <xsl:template match="datafield[@tag='588']">
    <datafield tag="500" ind1=" " ind2=" ">
      <xsl:apply-templates select="subfield[@code='a']" />
    </datafield>
  </xsl:template>

  <!--
      Ergänze, wenn möglich, GND-Nummer in `655`.
      @_marcFields 655
  -->
  <xsl:template match="datafield[@tag='655'][not(subfield[@code='0'])][subfield[@code='a'][1][map:contains($fields655, .)]]">
    <datafield tag="655" ind1=" " ind2="7">
      <xsl:sequence select="subfield[not(@code = ('0', '2'))]" />
      <xsl:sequence select="$fields655(subfield[@code='a'][1])/subfield[@code=('0', '2')]" />
    </datafield>

  </xsl:template>

  <!--
      Setze `655 ind1` je nach Sachverhalt.
      @_marcFields 655
  -->
  <xsl:template match="datafield[@tag='655']/@ind1">
    <xsl:attribute name="ind1">{if (../subfield[@code=('b', 'c')]) then '0' else ' '}</xsl:attribute>
  </xsl:template>

  <!--
      `690` und `691` nach `653`, wenn es keine anderen Standard-6XX gibt.
      @_marcFields 690 691 653
  -->
  <xsl:template match="datafield[@tag=('690', '691', '696')][not(../datafield[@tag=('600', '610', '611', '630', '650', '651')])]">
    <datafield tag="653" ind1=" " ind2=" ">
      <xsl:apply-templates select="subfield[not(@code = '2')]" />
    </datafield>
  </xsl:template>

  <!--
      Ergänze ein leeres `$$w` in `77X/78X`, wenn kein `$$w` vorhanden ist. Wenn bereits eines da ist, wird es
      in `common.xsl` bearbeitet.
      @_marcFields 770 772 773 774 775 776 777 780 785 786 787
  -->
  <xsl:template match="datafield[matches(@tag, '^7[78]')][not(subfield[@code='w'])]">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*" />
      <subfield code="w"></subfield>
    </xsl:copy>
  </xsl:template>

  <!--
      Dedupliziere Felder `830` anhand `$$v`. `@priority="1"` weil es sonst zu Ambiguitäten mit einer
      Regel in `common.xsl` kommt.
      @_marcFields 830
  -->
  <xsl:template match="datafield[@tag='830']" priority="1">
    <xsl:variable name="sfw" select="subfield[@code='w'][1]/text()" />
    <xsl:variable name="sfv" select="subfield[@code='v'][1]/text()" />
    <xsl:if test="not(preceding-sibling::datafield[@tag='830'][subfield[@code='v'][.=$sfv]])">
      <datafield tag="830" ind1=" " ind2="0">
        <subfield code="w">{
        if (starts-with($sfw, '(DE-600)') or starts-with($sfw, '(AT-OBV)')) then $sfw else ''
        }</subfield>
        <subfield code="v">{$sfv}</subfield>
      </datafield>
    </xsl:if>
  </xsl:template>

  <!--
      Entferne ISBD-Interpunktion. Muss im mode `sort` laufen, damit es nicht mit anderen
      Templates kollidiert.
  -->
  <xsl:template match="subfield/text()" mode="sort">
    <xsl:text>{mrclib:remove-isbd(.)}</xsl:text>
  </xsl:template>

  <!--
      Sortiere die Subfelder von 856
      @_marcFields 856
  -->
  <xsl:template match="datafield[@tag='856']" mode="sort">
    <xsl:call-template name="mrclib:sortSubfieldsToEnd">
      <xsl:with-param name="sortSpec" select="('3')" />
    </xsl:call-template>
  </xsl:template>

</xsl:stylesheet>
