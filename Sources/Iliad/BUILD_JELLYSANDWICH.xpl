<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step xmlns:p="http://www.w3.org/ns/xproc"
  version="3.0">
  
  <!--
     xmlns:c="http://www.w3.org/ns/xproc-step"
     
  Builds two HTML pages, one each for ILIAD and ODYSSEY -->
  
  <p:input port="source" href="src/EPIC-display.html"/>
  
  <p:identity name="html-template"/>
  
  <p:group  xmlns="http://www.w3.org/1999/xhtml">
  
    <p:insert match="html/head" position="last-child">
      <p:with-input port="insertion" expand-text="false" xml:space="preserve">
<script>
window.name = "iliad";      
window.onload = function() {
  SaxonJS.transform(
    { sourceLocation:     "ILIAD_lexica.xml",
      stylesheetLocation: "lexicalDisplay.sef",
      initialTemplate:    "incipit" }, "async" );
}     
</script>
</p:with-input>
    </p:insert>
    
    <p:insert match="footer" position="last-child">
      <p:with-input port="insertion">
        <p><b>Cybernetic Iliad</b> is a project of Wendell Piez, 2026.</p>
      </p:with-input>
    </p:insert>
    
    <p:insert match="style[@id='xmljellysandwich_css']" position="first-child">
      <p:with-input port="insertion" href="src/epic-display.css"/>
    </p:insert>
    
    <p:add-attribute match="/*" attribute-name="id" attribute-value="iliad"/>
    
  </p:group>
  
  <p:store href="../../docs/Homer/iliad.html" serialization="map{
    'html-version': 5 }"/>
  
  <p:identity>
    <p:with-input pipe="@html-template"/>
  </p:identity>

  <p:group  xmlns="http://www.w3.org/1999/xhtml">
    
    <p:insert match="html/head" position="last-child">
      <p:with-input port="insertion" expand-text="false" xml:space="preserve">
<script>
window.name = "odyssey";      
window.onload = function() {
  SaxonJS.transform(
    { sourceLocation:     "ODYSSEY_lexica.xml",
      stylesheetLocation: "lexicalDisplay.sef",
      initialTemplate:    "incipit" }, "async" );
}     
</script>
</p:with-input>
    </p:insert>
    
    <p:insert match="footer" position="last-child">
      <p:with-input port="insertion">
        <p><b>Cybernetic Odyssey</b> is a project of Wendell Piez, 2026.</p>
      </p:with-input>
    </p:insert>
    
    <p:insert match="style[@id='xmljellysandwich_css']" position="first-child">
      <p:with-input port="insertion" href="src/epic-display.css"/>
    </p:insert>
    
    <p:add-attribute match="/*" attribute-name="id" attribute-value="odyssey"/>
    
    <p:replace match="h1[@id='page_title']">
      <p:with-input port="replacement">
        <h1 id="page_title">Cybernetic Odyssey</h1>
      </p:with-input>
    </p:replace>
    
    <p:replace match="head/title">
      <p:with-input port="replacement">
        <title>Cybernetic Odyssey</title>
      </p:with-input>
    </p:replace>
    
    <p:replace match="p[@id='patiencePlease']">
      <p:with-input port="replacement">
        <p style="font-style:italic" id="patiencePlease">... Loading 9.5MB of <i>ODYSSEY</i> ...</p>
      </p:with-input>
    </p:replace>
    
  </p:group>
  
  <p:store href="../../docs/Homer/odyssey.html" serialization="map{
    'html-version': 5 }"/>
  
</p:declare-step>