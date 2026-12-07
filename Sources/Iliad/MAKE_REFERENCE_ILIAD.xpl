<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step xmlns:p="http://www.w3.org/ns/xproc"
  xmlns:c="http://www.w3.org/ns/xproc-step" version="3.0">

  <!--
  Purpose: read PerseusDL Treebank Iliad in
  Produce a clean XML result - legible, reasonably compact, TEIish

  so far: produces ILIAD in lines with word-level markup
    -->

  <p:input port="source" href="PerseusDL/tlg0012.tlg001.perseus-grc1.tb.xml"/>
  
  <!--<p:output port="result" serialization="map { 'indent': true() }"/>-->
  
  <p:xslt>
    <p:with-input port="stylesheet" href="src/treebank-to-teiish.xsl"/>
  </p:xslt>
  
  <p:xslt>
    <p:with-input port="stylesheet" href="src/treebank-tei-fixup.xsl"/>
  </p:xslt>
  
  <p:namespace-rename apply-to="elements" to="http://www.tei-c.org/ns/1.0"/>
  
  <p:add-attribute match="/*" attribute-name="id" attribute-value="iliad"/>
  
  <p:store href="../../docs/Homer/ILIAD_lexica.xml" 
    message="STORING ../../docs/Homer/ILIAD_lexica.xml"/>
  
</p:declare-step>