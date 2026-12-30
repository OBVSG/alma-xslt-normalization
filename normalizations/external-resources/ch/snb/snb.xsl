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
      Transformationen für den SRU-Import aus der Schweizerischen Nationalbibliothek

      Dieses Stylesheet basiert auf `ag-kva.xsl`.
      @title Import SNB
  -->

  <!--~doc:stylesheet
      Transformationen für den SRU-Import aus der Schweizerischen Nationalbibliothek
      @title external-resources/snb/snb.xsl
  -->

  <xsl:mode on-no-match="shallow-copy" />

  <xsl:import href="../ch-common.xsl" />

  <!--
      Felder die bedingungslos gelöscht werden sollen.
  -->
  <xsl:variable name="tagsToDeleteSnb"
                select="('085', '090', '535', '583', '591', '595', '598', '880')" />

  <!--
      Entferne Felder bedingungslos: 085, 090, 535, 583, 595, 598, 880
      @_marcFields 085 090 535 583 595 598 880
  -->
  <xsl:template match="datafield[@tag=$tagsToDeleteSnb]" />

  <!--
      Lösche alle `$$9`.
      @_marcFields all
  -->
  <xsl:template match="subfield[@code='9']" />

  <!--
      Bearbeite `008`:
      - Setze `008/06=c` won `LDR/07=i`
      - Setze `008/26=o` wenn `007 cr`
  -->
  <xsl:template match="controlfield[@tag='008']">
    <xsl:variable name="pos06" select="if (matches(../leader, '^.{7}i')) then 'c' else substring(., 7, 1)" />
    <xsl:variable name="pos23"
                  select="if (../controlfield[@tag='007'][starts-with(., 'cr')]) then 'o' else substring(., 24, 1)" />
    <controlfield tag="008">{
      mrclib:replace-control-substring(., 6, 6, $pos06)
      => mrclib:replace-control-substring(23, 23, $pos23)
    }</controlfield>
  </xsl:template>

  <!--
      Verschiebe `019` nach `591`, ignoriere `$$5`.
      @_marcFields 019 591
  -->
  <xsl:template match="datafield[@tag='019']">
    <datafield tag="591" ind1=" " ind2=" ">
      <xsl:apply-templates select="subfield[not(@code='5')]" />
    </datafield>
  </xsl:template>

  <!--
      Lösche Subfelder 0, 1, 2, 6, 8 aus `022`.
      @_marcFields 022
  -->
  <xsl:template match="datafield[@tag='022']/subfield[@code=('0', '1', '2', '6', '8')]" />

  <!--
      Lösche `0248#`.
      @_marcFields 024
  -->
  <xsl:template match="datafield[@tag='024'][@ind1='8']" />

  <!--
      Lösche `040$$c`.
      @_marcFields 040
  -->
  <xsl:template match="datafield[@tag='040']/subfield[@code='c']" />

  <!--
      Setze die Indikatoren von `028` fix auf "52".
      @_marcFields 028
  -->
  <xsl:template match="datafield[@tag='028']/(@ind1|@ind2)">
    <xsl:attribute name="{name()}">{if (name() eq 'ind1') then '5' else '2'}</xsl:attribute>
  </xsl:template>
  <!--
      Lösche `240$$2`.
      @_marcFields 240
  -->
  <xsl:template match="datafield[@tag='240']/subfield[@code='2']" />

  <!--
      In `264 $$c` ersetze `cop` durch `©`.
      @_marcFields 264
  -->
  <xsl:template match="datafield[@tag='264']/subfield[@code='c']/text()">
    <xsl:text>{replace(., '^cop ?', '© ')}</xsl:text>
  </xsl:template>

  <!--
      Lösche `500##$$aKatalogisat maschinell erstellt`
      @_marcFields 500
  -->
  <xsl:template match="datafield[@tag='500'][subfield[@code='a'][.='Katalogisat maschinell erstellt']]" />

  <!--
      Verschiebe `501`, `504`, `509`, `588` nach `500`. Ignoriere numerische Subfelder. Ziehe alle
      alphabetischen Subfelder mit ", " in ein `$$a` zusammen.
      @_marcFields 501 504 505 509 588 500
  -->
  <xsl:template match="datafield[@tag=('501', '504', '509', '588') or (@tag='505' and @ind1='2' and @ind2=' ')]">
    <datafield tag="500" ind1=" " ind2=" ">
      <subfield code="a">{string-join(subfield[matches(@code, '[a-z]')], ', ')}</subfield>
    </datafield>
  </xsl:template>

  <!--
      Lösche `5061#`.
      @_marcFields 506
  -->
  <xsl:template match="datafield[@tag='506'][@ind1='1'][@ind2=' ']" />

  <!--
      Lösche `516`, wenn `$$a` "PDF" oder "pdf" enthält.
      @_marcFields 516
  -->
  <xsl:template match="datafield[@tag='516'][subfield[@code='a'][matches(., 'pdf', 'i')]]" />

  <!--
      Verschiebe `659` nach `653`.
      @_marcFields 659 653
  -->
  <xsl:template match="datafield[@tag='659']/@tag">
    <xsl:attribute name="tag">653</xsl:attribute>
  </xsl:template>

  <!--
      Bearbeite `773`:
      - Indikatoren auf "08"
      - Bei Aufsätzen (`LDR/07=a`) `$$iEnthalten in` ergänzen
      - leeres `$$w`

      Zur Info: Die SNB liefert in `77308` nur Bindeeinheiten, daher wird dieses gelöscht.
      @_marcFields 773
  -->
  <xsl:template match="datafield[@tag='773']">
    <xsl:if test="@ind1 eq '0' and @ind2 eq ' '">
      <datafield tag="773" ind1="0" ind2="8">
        <xsl:if test="../leader[substring(., 8, 1) eq 'a']">
          <subfield code="i">Enthalten in</subfield>
        </xsl:if>
        <xsl:apply-templates select="subfield[not(@code=('w', 'v'))]" />
        <subfield code="w"></subfield>
        <xsl:apply-templates select="subfield[code='v']" />
      </datafield>
    </xsl:if>
  </xsl:template>

  <!--
      Teile `77608$$iErscheint auch als Druck-Ausgabe` in `$$i` und `$$n` auf.
      @_marcFields 776
  -->
  <xsl:template match="datafield[@tag='776'][subfield[@code='i'][.='Erscheint auch als Druck-Ausgabe']]">
    <datafield tag="776" ind1="0" ind2="8">
      <subfield code="i">Erscheint auch als</subfield>
      <subfield code="n">Druck-Ausgabe</subfield>
      <xsl:apply-templates select="subfield[not(@code='i')]" />
    </datafield>
  </xsl:template>

  <!--
      Lösche `856`, wenn `$$u` "fonoteca" enthält.
      @_marcFields 856
  -->
  <xsl:template match="datafield[@tag='856'][subfield[@code='u'][contains(., 'fonoteca')]]" />

  <!--
      Wandle `998` in `856` um. Erstelle `$$3`, wenn nötig/möglich.
      @_marcFields 998 856
  -->
  <xsl:template match="datafield[@tag='998']">
    <datafield tag="856" ind1="{@ind1}" ind2="{@ind2}">
      <xsl:apply-templates select="subfield[not(@code='y')]" />
      <xsl:choose>
        <xsl:when test="not(subfield[@code='3']) and @ind2 eq '0'">
          <subfield code="3">Volltext</subfield>
        </xsl:when>
        <xsl:when test="not(subfield[@code='3']) and subfield[@code='u'][contains(., 'toc')]">
          <subfield code="3">Inhaltsverzeichnis</subfield>
        </xsl:when>
        <xsl:when test="not(subfield[@code='3']) and subfield[@code='y']">
          <subfield code="3">{subfield[@code='y']}</subfield>
        </xsl:when>
        <xsl:otherwise />
      </xsl:choose>
    </datafield>
  </xsl:template>

</xsl:stylesheet>
