<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="xml" indent="yes"/>

<!-- Grouping by category -->
<xsl:key name="catKey" match="product[quantity >= 10]" use="category"/>

<xsl:template match="/products">
    <categories>

        <!-- Select distinct categories -->
        <xsl:for-each select="product[quantity >= 10][generate-id() =
            generate-id(key('catKey', category)[1])]">

            <category name="{category}">

                <!-- Products sorted by price descending -->
                <xsl:for-each select="key('catKey', category)">
                    <xsl:sort select="price" data-type="number" order="descending"/>

                    <product productname="{productname}">
                        <price><xsl:value-of select="price"/></price>
                        <quantity><xsl:value-of select="quantity"/></quantity>

                        <!-- total price -->
                        <total-price>
                            <xsl:value-of select="price * quantity"/>
                        </total-price>
                    </product>

                </xsl:for-each>

            </category>

        </xsl:for-each>

    </categories>
</xsl:template>

</xsl:stylesheet>