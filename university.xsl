<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" indent="yes"/>
    <xsl:template match="/">
        <html>
            <head><title>Student Report</title></head>
            <body>
                <h2>Student Information</h2>
                <p>ID: <xsl:value-of select="university/student/idNumber"/></p>
                <p>Name: <xsl:value-of select="concat(university/student/firstname, ' ', university/student/middlename, ' ', university/student/lastname)"/></p>
                <p>Course: <xsl:value-of select="university/student/course"/></p>
                <h3>Subjects</h3>
                <table border="1">
                    <tr>
                        <th>Title</th>
                        <th>Time</th>
                        <th>Day</th>
                        <th>Room</th>
                        <th>Grade</th>
                    </tr>
                    <xsl:for-each select="university/student/Subjects/subject">
                        <tr>
                            <td><xsl:value-of select="subjectTitle"/></td>
                            <td><xsl:value-of select="time"/></td>
                            <td><xsl:value-of select="day"/></td>
                            <td><xsl:value-of select="room"/></td>
                            <td><xsl:value-of select="numericGrade"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>