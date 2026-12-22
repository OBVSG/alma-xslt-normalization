<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:fn="http://www.w3.org/2005/xpath-functions"
                xmlns:map="http://www.w3.org/2005/xpath-functions/map"
                xmlns:utils="https://share.obvsg.at/xml/xsl/utils"
                xmlns:mrclib="https://share.obvsg.at/xml/xsl/mrclib"
                exclude-result-prefixes="xs utils mrclib"
                expand-text="yes"
                version="3.0">

  <xsl:mode name="sort" on-no-match="shallow-copy" />

  <!--
      Sort `363`.
      @_marcFields 363
  -->
  <xsl:template match="datafield[@tag='363']" mode="sort">
    <xsl:call-template name="mrclib:sortSubfieldsToEnd">
        <xsl:with-param name="sortSpec" select="('0', '1', '2', '8', '9')" />
      </xsl:call-template>
  </xsl:template>

  <!--
      Sortiere die Subfelder von 600, 610, 630, 650, 651
      @_marcFields 600 610 630 650 651
  -->
  <xsl:template match="datafield[@tag=('600', '610', '611', '630', '650', '651')]" mode="sort">
    <xsl:call-template name="mrclib:sortSubfieldsToEnd">
      <xsl:with-param name="sortSpec" select="('0', '1', '2', '3', '4e', '7', '9')" />
    </xsl:call-template>
  </xsl:template>

  <!--
      Sortiere die Subfelder von 611
      @_marcFields 611
  -->
  <xsl:template match="datafield[@tag=('611')]" mode="sort">
    <xsl:call-template name="mrclib:sortSubfieldsToEnd">
      <xsl:with-param name="sortSpec" select="('0', '1', '2', '3', '4j', '7', '9')" />
    </xsl:call-template>
  </xsl:template>

  <!--
      Sort `689`.
      @_marcFields 689
  -->
  <xsl:template match="datafield[@tag='689']" mode="sort">
    <xsl:call-template name="mrclib:sortSubfieldsToEnd">
        <xsl:with-param name="sortSpec" select="('D', 'A', '0', '1', '2', '9')" />
      </xsl:call-template>
  </xsl:template>

  <!--
      Entferne leere Subfelder
  -->
  <xsl:template match="subfield[not(text())]" mode="sort" />

  <!--
      Entferne leer Felder
  -->
  <xsl:template match="datafield[not(subfield/text())]" mode="sort" />

 </xsl:stylesheet>
