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


</xsl:stylesheet>
