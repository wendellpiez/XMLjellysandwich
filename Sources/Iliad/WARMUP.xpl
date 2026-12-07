<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step xmlns:p="http://www.w3.org/ns/xproc" version="3.0">
  
  <p:input port="source">
    <p:inline>
      <SUCCESS>Warmed up...</SUCCESS>
    </p:inline>
  </p:input>
  <p:output port="result" serialization="map { 'omit-xml-declaration': true(), 'indent': true() }"/>
  
  <p:identity message="...-- warming up { p:system-property('p:product-name') } { p:system-property('p:product-version') }">
    <p:with-input select="*"/>
  </p:identity>
  
</p:declare-step>