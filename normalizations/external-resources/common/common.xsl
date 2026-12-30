<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:utils="https://share.obvsg.at/xml/xsl/utils"
                xmlns:mrclib="https://share.obvsg.at/xml/xsl/mrclib"
                exclude-result-prefixes="xs utils mrclib"
                expand-text="yes"
                version="3.0">

  <xsl:mode on-no-match="shallow-copy" />
  <!--~doc:stylesheet
      Gemeinsame Transformationen für SRU-Importe

      @title: Gemeinsame Transformationen für SRU-Importe
  -->

  <xsl:include href="../../../mrclib-xslt/xslt/mrclib.xsl" />
  <xsl:include href="sort.xsl" />

  <!--
      `LDR/17` auf " " setzen.
      @_marcFields leader
  -->
  <xsl:template match="leader">
    <leader>{mrclib:replace-control-substring(., 17, 18, ' c')}</leader>
  </xsl:template>

  <!--
      Befülle 008/35-37=und mit Wert aus 041, wenn vorhanden.
      @_marcFields 008
  -->
  <xsl:template match="controlfield[@tag='008'][substring(., 36, 3) eq 'und']">
    <xsl:variable name="lang" select="if (../datafield[@tag='041']/subfield[@code='a']) then (../datafield[@tag='041']/subfield[@code='a'])[1] else '   '" />
    <controlfield tag="008">{mrclib:replace-control-substring(., 35, 37, $lang)}</controlfield>
  </xsl:template>

  <!--
      Setze `007t` auf `007tu`, wenn keine weiter `007t[abcduz]` vorhanden ist.
      Ist eine `007t[abcduz]` vorhanden, lösche `007t` ersatzlos.
      @_marcFields 007
  -->
  <xsl:template match="controlfield[@tag='007'][.='t']">
    <xsl:if test="not(../controlfield[@tag='007'][matches(., '^t[abcduz]$')])">
      <controlfield tag="007">tu</controlfield>
    </xsl:if>
  </xsl:template>

  <!--
      Lösche `010 $$z`.
      @_marcFields 010
  -->
  <xsl:template match="datafield[@tag='010']/subfield[@code='z']" />

  <!--
      Bearbeite `040`: Entferne SFa, setze SFb auf 'ger'.
      @_marcFields 040
  -->
  <xsl:template match="datafield[@tag='040']">
    <xsl:copy>
      <xsl:apply-templates select="@*" />
      <subfield code="b">ger</subfield>
      <xsl:apply-templates select="subfield[not(@code=('a', 'b'))]" />
    </xsl:copy>
  </xsl:template>

  <!--
      Setze `041 ind1` auf blank.
      @_marcFields 041
  -->
  <xsl:template match="datafield[@tag='041']/@ind1">
    <xsl:attribute name="ind1" select="' '" />
  </xsl:template>

  <!--
      Ändere 084$$2bcl auf $$2bkl
      @_marcFields 084
  -->
  <xsl:template match="datafield[@tag='084']/subfield[@code='2'][.='bcl']">
    <subfield code="2">bkl</subfield>
  </xsl:template>

  <!--
      Füge Nichtsortierzeichen Feldern ein, die entsprechende Indikatoren haben.
      @_marcFields 130 630 730 222 240 242 243 245 830
  -->
  <xsl:template match="datafield[(@tag = ('130', '630', '730', '740') and @ind1 ne '0')
                       or (@tag = ('222', '240', '242', '243', '245', '830') and @ind2 ne '0')]
                       /subfield[@code='a']">
    <subfield code="a">{mrclib:non-filing-chars(.)}</subfield>
  </xsl:template>

  <!--
      Indikator 1 auf "0" stellen in `130`, '630', '730'. Die Nichtsortierzeichen werden im entsprechenden Template gesetzt.
      @_marcFields 130 630 730
  -->
  <xsl:template match="datafield[@tag=('130', '630', '730')]/@ind1">
    <xsl:attribute name="ind1">0</xsl:attribute>
  </xsl:template>

  <!--
      Indikator 2 auf "0" stellen in `222`, `240`, `242`, `243`, `245`, `830`. Die Nichtsortierzeichen
      werden im entsprechenden Template gezetzt.
      @_marcFields 222 240 242 243 245 830
  -->
  <xsl:template match="datafield[@tag=('222', '240', '242', '243', '245', '830')]/@ind2">
    <xsl:attribute name="ind2">0</xsl:attribute>
  </xsl:template>

  <!--
      Entferne ausgeschrieben Beziehungskennzeichen in `$$e`/`$$j`, wenn es einen Code gibt.
      @_marcFields 100 110 111 700 710 711 751
  -->
  <xsl:template match="(datafield[@tag=('100', '110', '700', '710', '751')]/subfield[@code='e']|datafield[@tag=('111', '711')]/subfield[@code='j'])[../subfield[@code='4'] and not(../subfield[@code='4'][.='oth'])]" />

  <!--
      Setze den ersten Indikator von `240` fix auf "1"
  -->
  <xsl:template match="datafield[@tag='240']/@ind1">
    <xsl:attribute name="ind1">1</xsl:attribute>
  </xsl:template>

  <!--
      Setze die Indikatoren von `24619` auf '3#'.
      @_marcFields 246
  -->
  <xsl:template match="datafield[@tag='246'][@ind1='1'][@ind2='9']">
    <datafield tag="246" ind1="3" ind2=" ">
      <xsl:apply-templates />
    </datafield>
  </xsl:template>

  <!--
      Füge Nichtsortierzeicen in `880` ein.
      @_marcFields
  -->
  <xsl:template match="datafield[@tag='880'][subfield[@code='6'][substring(., 1, 3) = ('130', '630', '730', '222', '240', '242', '243', '245', '830')]]/subfield[@code='a']">
    <subfield code="a">{mrclib:non-filing-chars(.)}</subfield>
  </xsl:template>

  <!--
      Ändere `044$$a` auf `$$c` wenn es kein `$$c` gibt und `$$a` mit "X"
      beginnt und einen Bindestrich enthält (also ein Ländercode im der Form
      'XA-DE' ist). Lösche es andernfalls.
      @_marcFields 044
  -->
  <xsl:template match="datafield[@tag='044']/subfield[@code='a']">
    <xsl:if test="not(exists(../subfield[@code='c'])) and contains(., '-')">
      <subfield code="c">{.}</subfield>
    </xsl:if>
  </xsl:template>

  <!--
      Entferne Subfeld a aus `336`, `337`, `338`, wenn es ein `$$b` gibt.
      @_marcFields 336 337 338
  -->
  <xsl:template match="datafield[@tag=('336', '337', '338')][subfield[@code='b']]/subfield[@code='a']" />

  <!--
      Entferne subfeld 2 aus `336`, `337`, `338`, wenn sein Wert mit 'rda' beginnt.
      @_marcFields 336 337 338
  -->
  <xsl:template match="datafield[@tag=('336', '337', '338')]/subfield[@code='2'][starts-with(., 'rda')]" />

  <!--
      Setze Indikator 1 von `490` von '0' auf '1', wenn es eine `8XX` gibt.

      Prüfung auf `8XX` und nicht nur `830`, weil internationale Datenquellen
      nicht nur `830` verwenden. Diese werden dann in in `830` verwandelt, aber
      eben noch nicht im Eingabebaum.
      @_marcFields 490
  -->
  <xsl:template match="datafield[@tag='490'][@ind1='0'][../datafield[@tag=('800', '810', '811', '830')]]/@ind1">
    <xsl:attribute name="ind1">1</xsl:attribute>
  </xsl:template>

  <!--
      Setze Indikator 1 von `490` von '1' auf '0', wenn es keine `8XX` gibt.

      Prüfung auf `8XX` und nicht nur `830`, weil internationale Datenquellen
      nicht nur `830` verwenden. Diese werden dann in in `830` verwandelt, aber
      eben noch nicht im Eingabebaum.
      @_marcFields 490
  -->
  <xsl:template match="datafield[@tag='490'][@ind1=(' ', '1')][not(../datafield[@tag=('800', '810', '811', '830')])]/@ind1">
    <xsl:attribute name="ind1">0</xsl:attribute>
  </xsl:template>

  <!--
      Lösche `490$$x`.
      @_marcFields 490
  -->
  <xsl:template match="datafield[@tag='490']/subfield[@code='x']" />

  <!--
      Setze `505 ind1` auf "8".
      @_marcFields 505
  -->
  <xsl:template match="datafield[@tag='505']/@ind1">
    <xsl:attribute name="ind1">8</xsl:attribute>
  </xsl:template>

  <!--
      Setze `505 ind2`. Wenn `$$a` dann blank, sonst `0`
      @_marcFields 505
  -->
  <xsl:template match="datafield[@tag='505']/@ind2">
    <xsl:attribute name="ind2">{if (../subfield[@code='a']) then ' ' else '0'}</xsl:attribute>
  </xsl:template>

  <!--
      Setze `655 ind2` je mach Sachverhalt.
      @_marcFields 655
  -->
  <xsl:template match="datafield[@tag='655']/@ind2">
    <xsl:variable name="ind2">
      <xsl:choose>
        <xsl:when test=". = ('0', '1', '2', '3', '5', '6')">{.}</xsl:when>
        <xsl:when test="../subfield[@code='2']/text()">7</xsl:when>
        <xsl:otherwise>4</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:attribute name="ind2">{$ind2}</xsl:attribute>
  </xsl:template>

  <!--
      Ändere `689 $$9g:...` in `$$g`. Entferne `^g:`.
      @_marcFields 689
  -->
  <xsl:template match="datafield[@tag='689']/subfield[@code='9'][starts-with(., 'g:')]">
    <subfield code="g">{substring(., 3)}</subfield>
  </xsl:template>

  <!--
      Lösche `690`.
      @_marcFields 690
  -->
  <xsl:template match="datafield[@tag=('690', '691')]" />

  <!--
      Entferne Systemnummern aus `7XX/8XX$$w`, außer sie sind aus dem OBV oder der ZDB.
      @_marcFields 7XX 8XX
  -->
  <xsl:template match="datafield[matches(@tag, '^[78]')]/subfield[@code='w'][not(starts-with(., '(AT-OBV)') or starts-with(., '(DE-600)'))]">
    <subfield code="w"></subfield>
  </xsl:template>

  <!--
      Bearbeite `77X` und `78X`.

      Wenn es ein `$$w` mit einer OBV- oder ZDB-Nummer gibt, behalte es; füge ein leeres `$$w` ein.
      @_marcFields 770 772 773 774 775 776 777 780 785 786 787
  -->
  <xsl:template match="datafield[matches(@tag, '^7[78]')]">
    <xsl:copy>
      <xsl:apply-templates select="subfield[not(@code='w')]|@*" />
      <xsl:apply-templates select="subfield[@code='w'][starts-with(., '(AT-OBV)') or starts-with(., '(DE-600)')]" />
      <subfield code="w"></subfield>
    </xsl:copy>
  </xsl:template>

  <!--
      Setze Indikatoren von `77X` fix auf `08`.
      @_marcFields 770 772 773 774 775 776 777
  -->
  <xsl:template match="datafield[starts-with(@tag, '77')]/(@ind1|@ind2)">
    <xsl:attribute name="{name()}">{if (name() eq 'ind1') then '0' else '8'}</xsl:attribute>
  </xsl:template>

  <!--
      Setze `78X ind1` auf "0".
      @_marcFields 780 785 786 787
  -->
  <xsl:template match="datafield[matches(@tag, '^78[0567]')]/@ind1">
    <xsl:attribute name="ind1">0</xsl:attribute>
  </xsl:template>

  <!--
      Verschiebe `800`, `810`, `811` nach `830#0`, lösche alle Subfelder außer
      `$$v` und `$$w`. Behalte den Wert in `$$w`, wenn aus OBV oder ZDB, sonst
      leeres `$$w` einfügen.

      @_marcFields 800 810 811 830
  -->
  <xsl:template match="datafield[@tag=('800', '810', '811', '830')]">
    <datafield tag="830" ind1=" " ind2="0">
      <xsl:choose>
        <xsl:when test="subfield[@code='v']">
          <xsl:sequence select="subfield[@code='v']" />
        </xsl:when>
        <xsl:otherwise>
          <subfield code="v"></subfield>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:choose>
        <xsl:when test="subfield[@code='w'][starts-with(., '(DE-600)') or starts-with(., '(AT-OBV)')]">
          <xsl:sequence select="subfield[@code='w'][starts-with(., '(DE-600)') or starts-with(., '(AT-OBV)')]" />
        </xsl:when>
        <xsl:otherwise>
          <subfield code="w"></subfield>
        </xsl:otherwise>
      </xsl:choose>
    </datafield>
  </xsl:template>

  <!--
      Entferne Feld `850`. Wo auch immer das vorkommen mag.

      @_marcFields 850
  -->
  <xsl:template match="datafield[@tag='850']" />

  <!--
      Entferne `$$B` aus `856`.
      @_marcFields 856
  -->
  <xsl:template match="datafield[@tag='856']/subfield[@code='B']" />

  <!--
      Entferne `852`.

      Wir wollen keine Bestandsangaben in bibliografischen Datensätzen.
      @_marcFields 852
  -->
  <xsl:template match="datafield[@tag='852']" />

  <!--
      Lösche `883` (Metadatenprovenienz).
      @_marcFields 883
  -->
  <xsl:template match="datafield[@tag='883']" />

  <!--
      Lösche `$$8` endend mit '\p'. Dient der Verlinkung mit `883`, das im
      [entsprechenden Template](#temp;datafield[@tag='883']) gelöscht wird.
  -->
  <xsl:template match="subfield[@code='8'][ends-with(., '\p')]" />

  <!--
      Tausche '<Start of String>' (`U+0098`) und '<String Terminator>' (`U+009C`) gegen Nichtsortierzeichen.
      @_marcFields all
  -->
  <xsl:template match="datafield/subfield/text()">
    <xsl:text>{replace(., '&#x98;', '&lt;&lt;') => replace('&#x9C;', '&gt;&gt;')}</xsl:text>
  </xsl:template>

  <!--
      Liste der Tags, die gelöscht werden sollen.
  -->
  <xsl:variable name="tagsToDelete"
                select="('037', '361')" />

  <!--
      Felder, die immer gelöscht werden sollten. Das sind `037`, `361`
      @_marcFields 037 361
  -->
  <xsl:template match="datafield[@tag=$tagsToDelete]" />

  <!--
      `9XX` bis auf `912` löschen.
      @_marcFields 9XX
  -->
  <xsl:template match="datafield[starts-with(@tag, '9')][not(@tag eq '912')]" />

  <!--
      Entferne Metadaten in `MOD` und `SRC`. Diese sind nur für die Verarbeitung
      eingefügt worden und sollen nicht in die Ausgabe.
      @_marcFields MOD SRC
  -->
  <xsl:template match="datafield[@tag=('MOD', 'SRC')]" />

  <!--
      Erstelle `007` je nach `LDR/06`.
      @context record
  -->
  <xsl:template name="create007">
    <xsl:variable name="ldr06" select="substring(leader, 7, 1)" />
    <xsl:choose>
      <xsl:when test="$ldr06 eq 'a'">
        <controlfield tag="007">tu</controlfield>
      </xsl:when>
      <xsl:when test="$ldr06 eq 'c'">
        <controlfield tag="007">qu</controlfield>
      </xsl:when>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>
