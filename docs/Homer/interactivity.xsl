<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/1999/xhtml"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xpath-default-namespace="http://www.w3.org/1999/xhtml"
    xmlns:ixsl="http://saxonica.com/ns/interactiveXSLT"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="#all"
    extension-element-prefixes="ixsl"
    expand-text="true"
    version="3.0">
    
    <!-- Called by lexicalDisplay.xsl, this XSLT binds unprefixed names
    to the HTML namespace -->
    
    
    <xsl:variable name="cunliffe-file" select="'cunliffe-unified_lexica.xml'"/>
    <xsl:variable name="cunliffe"      select="document($cunliffe-file)"/>
    
    <!--<xsl:key name="lexentry-for-lemma" match="tei:div" use="@n"/>-->
    
    <xsl:key name="lexentry-for-id" match="tei:div" use="@xml:id"/>
    
    <xsl:template name="initialize-lexicon">
        <ixsl:schedule-action document="{ $cunliffe-file }">
          <xsl:call-template name="insert-cunliffe-header"/>
        </ixsl:schedule-action>
    </xsl:template>
    
    <xsl:template name="insert-cunliffe-header">
        <xsl:result-document href="#lexicon" method="ixsl:replace-content">
            <xsl:apply-templates mode="lexicography" select="$cunliffe/*/tei:teiHeader"/>
        </xsl:result-document>
    </xsl:template>
    
    <xsl:template name="insert-credits">
        <xsl:result-document href="#credits" method="ixsl:replace-content">
            <xsl:apply-templates mode="doing-header" select="/*/tei:header"/>
        </xsl:result-document>
    </xsl:template>
    
    <xsl:import href="expand-tb-postagging.xsl"/>
    
    <xsl:template mode="ixsl:onclick" priority="101"
        match="span[exists(@data-lexentry)]">
        <!--<xsl:call-template name="highlight-mine"/>-->
        
        <xsl:variable name="pos_markup" as="xs:string?">
            <xsl:apply-templates select="@data-postag" mode="expand-pos"/>
        </xsl:variable>
        <xsl:result-document href="#lexicon" method="ixsl:replace-content">
            <p><span class="morph-form">{ . }</span> ({ @data-postag => substring(1, 1) => $POS() }): { $pos_markup }</p>
            <xsl:apply-templates select="key('lexentry-for-id', @data-lexentry, $cunliffe)"
                mode="lexicography">
                <xsl:with-param name="word" tunnel="true" select="."/>
            </xsl:apply-templates>
        </xsl:result-document>    
    </xsl:template>
    
    <xsl:template mode="ixsl:onclick" priority="101"
        match="section[@class='book']/p/span[empty(@data-lexentry)]">
        <xsl:variable name="morpho-link" as="xs:string" expand-text="true">https://logeion.uchicago.edu/morpho/{ . }</xsl:variable>
        <xsl:variable name="pos_markup" as="xs:string?">
            <xsl:apply-templates select="@data-postag" mode="expand-pos"/>
        </xsl:variable>
        <xsl:sequence select="ixsl:window() => ixsl:call( 'open', [$morpho-link,'morpho'] )" />    
    </xsl:template>
    
    <xsl:template mode="ixsl:onclick" priority="101"
        match="span[@class='morph-form']">
        <xsl:variable name="morpho-link" as="xs:string" expand-text="true">https://logeion.uchicago.edu/morpho/{ . }</xsl:variable>
        <xsl:variable name="pos_markup" as="xs:string?">
            <xsl:apply-templates select="@data-postag" mode="expand-pos"/>
        </xsl:variable>
        <xsl:sequence select="ixsl:window() => ixsl:call( 'open', [$morpho-link,'morpho'] )" />    
    </xsl:template>
    
    
    
    
    <xsl:template mode="ixsl:onclick" match="span[@class='ref'][exists(@data-target)]" priority="99">
        
        <xsl:result-document href="#lexicon" method="ixsl:replace-content">
            <xsl:sequence expand-text="true">
                <p>[{ ancestor::div[@class='lexentry']/p[@class='head']/string(.) }]</p>
                <xsl:apply-templates select="key('lexentry-for-id', @data-target, $cunliffe)"
                    mode="lexicography"/>
            </xsl:sequence>
        </xsl:result-document>    
    </xsl:template>
    
    <xsl:template mode="ixsl:onclick" match="button[@id='clearAll']">
        <xsl:call-template name="insert-cunliffe-header"/>
        <xsl:result-document href="#tracer" method="ixsl:replace-content">
            <h5>Track</h5>
        </xsl:result-document>
        <xsl:apply-templates select="key('lines-by-class',$highlighter)" mode="unhighlight"/>
        
    </xsl:template>
        
    <xsl:template mode="ixsl:onclick" match="span[contains-token(@class,'bibl')]">
        <xsl:variable name="window" as="xs:string" expand-text="true">{ /html/@id }</xsl:variable>
        <xsl:sequence select="ixsl:window() => ixsl:call('open', [ concat('#',@data-lineNo), $window ] )"/>
    </xsl:template>
    
    <xsl:key name="spans-by-lemmata" match="span" use="@data-lemma"/>
    
    <xsl:key name="lines-by-class"   match="p" use="tokenize(@class,' ')"/>
    
    <!--<xsl:template name="highlight-mine">
        <xsl:apply-templates mode="unhighlight" select="key('spans-by-class','recognized')"/>
        <xsl:apply-templates mode="highlight" select="key('spans-by-lemmata',@data-lemma)"/>
        
    </xsl:template>-->
    
    <xsl:variable name="highlighter" select="'inView'"/>
    
    <xsl:template mode="ixsl:onclick" match="p[contains-token(@class,$highlighter)]" priority="101">
        <xsl:variable name="lineNo" select="string(@id)"/>
        <ixsl:set-attribute name="class" select="tokenize(@class,' ')[not(.=$highlighter)] => string-join(' ')"/>
        <xsl:for-each select="id('tracer')/child::p[span/@data-lineNo=$lineNo]">
            <xsl:message>poo!</xsl:message>
            <xsl:result-document href="?." method="ixsl:replace-element"/>            
        </xsl:for-each>
    </xsl:template>
    
    <xsl:template mode="ixsl:onclick" match="p[contains-token(@class,'line')]">
        <xsl:apply-templates select="." mode="tracing"/>
        <ixsl:set-attribute name="class" select="(@class => tokenize(' '),$highlighter) => distinct-values() => string-join(' ')"/>
    </xsl:template>
    
    <xsl:template mode="tracing" match="p">
        <xsl:result-document href="#tracer" method="ixsl:append-content">
            <p><span class="bibl lnkd" data-lineNo="{ @id }">
                <xsl:text>{ if (ancestor::*/@id='odyssey') then 'Od' else 'Il' }. { @data-no }</xsl:text>
            </span>
            </p>
        </xsl:result-document>
        <xsl:sequence select="ixsl:page()/id('tracer')/child::*[last()]/ixsl:call(.,'scrollIntoView', [])"/>
    </xsl:template>
    
    <xsl:template mode="unhighlight" match="*">
        <xsl:variable name="classes" select="@class => tokenize(' ')"/>
        <ixsl:set-attribute name="class" select="$classes[not(.=$highlighter)] => distinct-values() => string-join(' ')"/>
    </xsl:template>
    
</xsl:stylesheet>