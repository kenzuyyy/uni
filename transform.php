<?php
$xml = new DOMDocument();
$xml->load('university.xml');

$xsl = new DOMDocument();
$xsl->load('university.xsl');  

$proc = new XSLTProcessor();
$proc->importStylesheet($xsl);

echo $proc->transformToXML($xml);


//php -S localhost:8000
//http://localhost:8000/transform.php

?>
