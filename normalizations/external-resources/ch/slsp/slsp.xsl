<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:fn="http://www.w3.org/2005/xpath-functions"
                xmlns:map="http://www.w3.org/2005/xpath-functions/map"
                xmlns:utils="https://share.obvsg.at/xml/xsl/utils"
                xmlns:mrclib="https://share.obvsg.at/xml/xsl/mrclib"
                exclude-result-prefixes="xs utils mrclib"
                expand-text="yes"
                version="3.0">

  <xsl:mode on-no-match="shallow-copy" />

  <xsl:import href="../ch-common.xsl" />

  <!--
      Liste der Tags, die bedingungslos zu löschen sind.
  -->
  <xsl:variable name="tagsToDeleteSlsp"
                select="('019', '042', '043', '045', '046', '047', '048', '055', '060', '066',
                        '070', '072', '090', '760', '852', '880', 'AVE')" />

  <!--
      Entferne Felder bedingungslos: 019, 042, 043, 045, 046, 047, 048, 055, 060, 066, 070, 072, 090, 760, 852, 880, AVE
      @_marcFields 019 042 043 045 046 047 048 055 060 066 070 072 090 760 852 880 AVE
  -->
  <xsl:template match="datafield[@tag=$tagsToDeleteSlsp]" />

  <!--
      Entferne alle Subfelder 6, da `880` nicht übernommen wird. Die `880` wird von den Schweizern für zusätzliche
      Normdatenlinks verwendet.
  -->
  <xsl:template match="subfield[@code='6']" />

  <!--
      Entferne `506$$a`.
      @_marcFields 506
  -->
  <xsl:template match="datafield[@tag='506']/subfield[@code='a']" />

</xsl:stylesheet>
