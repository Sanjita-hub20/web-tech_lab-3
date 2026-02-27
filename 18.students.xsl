<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" indent="yes"/>

    <xsl:template match="/students">
        <html>
            <body>
                <h2>Student Result</h2>
                <xsl:apply-templates select="student"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="student">
        <div style="margin-bottom:20px;">
            <b>Name:</b> <xsl:value-of select="name"/><br/>
            <b>Reg No:</b> <xsl:value-of select="reg_no"/><br/>
            <b>Symbol No:</b> <xsl:value-of select="symbol_number"/><br/>

            <b>Total Marks:</b>
            <xsl:value-of select="marks/web + marks/sad + marks/dsa + marks/java + marks/stat"/>
            <br/>

            <b>Percentage:</b>
            <xsl:value-of select="(marks/web + marks/sad + marks/dsa + marks/java + marks/stat) div 5"/>
        </div>
    </xsl:template>

</xsl:stylesheet>