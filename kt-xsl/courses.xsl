<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:param name="teacher" select="'Борисов И.О.'"/>
    <xsl:param name="topic" select="'XML'"/>
    <xsl:param name="both" select="'XSLT'"/>

    <xsl:key name="teacherKey" match="teachers/teacher" use="."/>
    <xsl:key name="topicKey" match="keywords/keyword" use="."/>

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Наши курсы</title>
            </head>
            <body>
                <h1>Наши курсы</h1>

                <h3>Курсы, которые читает <xsl:value-of select="$teacher"/></h3>
                <ul>
                    <xsl:for-each select="key('teacherKey', $teacher)">
                        <li><xsl:value-of select="../../title"/></li>
                    </xsl:for-each>
                </ul>

                <h3>Курсы, которые используют <xsl:value-of select="$topic"/></h3>
                <ul>
                    <xsl:for-each select="key('topicKey', $topic)">
                        <li><xsl:value-of select="../../title"/></li>
                    </xsl:for-each>
                </ul>

                <h3>Курсы, которые читает <xsl:value-of select="$teacher"/> и где есть тема <xsl:value-of select="$both"/></h3>
                <ul>
                    <xsl:for-each select="key('topicKey', $both)[../../teachers/teacher = $teacher]">
                        <li><xsl:value-of select="../../title"/></li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
