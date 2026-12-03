<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step xmlns:p="http://www.w3.org/ns/xproc"
  xmlns:c="http://www.w3.org/ns/xproc-step" version="3.0">

  <!--
  Purpose: read PerseusDL Treebank Iliad in
  Produce a clean XML result - legible, reasonably compact, TEIish

  so far: produces ILIAD in lines with word-level markup
    -->

  <p:input port="source" sequence="true">
    <p:document href="wendellpiez/gcHomerica/cunliffe.lexentries.unicode.xml"/>
    <p:document href="wendellpiez/gcHomerica/cunliffe.hompers.unicode.xml"/>
  </p:input>
  
  <!--<p:output port="result" serialization="map { 'indent': true() }"/>-->
  
  
  <!-- "http://www.tei-c.org/ns/1.0" -->
  
  <p:identity name="inputs"/>
  
  <p:group  xmlns="http://www.tei-c.org/ns/1.0">
    
  <p:identity name="all-as-TEI">
    <p:with-input port="source" exclude-inline-prefixes="#all">
      <TEI>
        <text>
          <body/>
        </text>
      </TEI>    
    </p:with-input>
  </p:identity>
  
  <p:insert match="/TEI/text/body" position="first-child">
    <p:with-input port="insertion" pipe="@inputs" select="/TEI/text/body/*"/>
  </p:insert>

  <p:insert match="/TEI" position="first-child">
    <p:with-input port="insertion" href="cunliffe-teiHeader.xml"/>
  </p:insert>

  <!-- we can do without -->
  <p:unwrap match="foreign[@xml:lang='greek']"/>
  <p:delete match="@xml:lang[.='greek']"/>
    
  <!-- Too bad, but you can get them from the upstream -->
  <p:delete match="pb"/>


    <p:xslt name="bibl-normalizer">
      <p:with-input port="stylesheet" href="src/bibl-fixup.xsl"/>
    </p:xslt>
  </p:group>
  
  <p:store serialization="map { 'indent': false() }"
               href="../../docs/Homer/cunliffe-unified_lexica1.xml" 
    message="STORING ../../docs/Homer/cunliffe-unified_lexica.xml"/>
  
  <!--<p:xslt> use this logic in display instead
      look up *all* terms that have cunliffe lexentries not just the cited ones
      passing the cited term ID in from the type for highlighting
      
    <p:with-input port="stylesheet" href="src/treebank/annotate-cunliffe.xsl"/>
  </p:xslt>
  
  <p:store href="data/ILIAD_pos-linked.xml"  serialization="map { 'indent': true() }"
    message="STORING data/ILIAD_pos-linked.xml"/>-->
  
</p:declare-step>