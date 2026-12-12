<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:param name="filename"/>
    <xsl:param name="pair"/>
    <xsl:key name="alto-file" use="'image'"
             match="/*[local-name()='alto']/*[local-name()='Description']/*[local-name()='sourceImageInformation']/*[local-name()='fileName']"/>
    <xsl:key name="page-file" use="'image'"
             match="/*[local-name()='PcGts']/*[local-name()='Page']/@imageFilename"/>

    <xsl:template match="/">
        <xsl:if test="not(key('alto-file', 'image') | key('page-file', 'image'))">
            <xsl:message terminate="yes">Missing image reference in ground-truth XML for pair <xsl:value-of select="$pair"/></xsl:message>
        </xsl:if>
        <xsl:apply-templates/>
    </xsl:template>
    <xsl:template match="@*|node()">
        <xsl:copy><xsl:apply-templates select="@*|node()"/></xsl:copy>
    </xsl:template>
    <xsl:template match="key('alto-file', 'image')">
        <xsl:copy><xsl:copy-of select="@*"/><xsl:value-of select="$filename"/></xsl:copy>
    </xsl:template>
    <xsl:template match="key('page-file', 'image')">
        <xsl:attribute name="imageFilename"><xsl:value-of select="$filename"/></xsl:attribute>
    </xsl:template>
</xsl:stylesheet>
