<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:template match="/">
    <html>
      <head>
        <style>
          body {
            font-family: Arial, sans-serif;
            text-align: center;
          }
          .header-bar { background-color: green; color: white; padding: 10px; font-weight: bold; font-size: 24px; border: 1px solid #ccc; }
          .container { border: 1px solid #ddd; margin: 5px 0; padding: 10px; background-color: #f9f9f9; }
          .cat-title { color: green; font-size: 20px; font-weight: bold; text-decoration: underline; margin-bottom: 5px; }
          .item { font-size: 14px; font-weight: bold; margin: 2px 0; }
        </style>
      </head>
      <body>
        <div class="header-bar">
          <xsl:value-of select="course_data/main_title"/>
        </div>

        <xsl:for-each select="course_data/category">
          <div class="container">
            <div class="cat-title">
              <xsl:value-of select="@name"/>
            </div>
            <xsl:for-each select="item">
              <div class="item" style="color: {@color};">
                <xsl:value-of select="."/>
              </div>
            </xsl:for-each>
          </div>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>