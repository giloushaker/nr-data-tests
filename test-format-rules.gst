<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<gameSystem id="sys-944e-c508-f2ce-0ed5" name="test-format-rules" battleScribeVersion="2.03" revision="1" type="gameSystem" xmlns="http://www.battlescribe.net/schema/gameSystemSchema">
  <categoryEntries>
    <categoryEntry name="Default Category" id="default-category"/>
  </categoryEntries>
  <forceEntries>
    <forceEntry name="Default Force" hidden="false" id="default-force">
      <categoryLinks>
        <categoryLink name="Default Category" hidden="false" id="default-force-category-link" targetId="default-category"/>
      </categoryLinks>
    </forceEntry>
  </forceEntries>
  <selectionEntries>
    <selectionEntry type="upgrade" import="true" name="Default Root Entry" hidden="false" id="default-entry">
      <categoryLinks>
        <categoryLink targetId="default-category" id="default-category-link" primary="true" name="Default Category" hidden="false"/>
      </categoryLinks>
      <profiles>
        <profile name="1" typeId="pt-before" typeName="Before" hidden="false" id="c9b6-39b9-9771-2bbd">
          <characteristics>
            <characteristic name="Dice" typeId="ct-dice-before">1D6+6+6+0</characteristic>
            <characteristic name="Eval" typeId="ct-eval-before">6+6+6+0</characteristic>
            <characteristic name="Sign" typeId="ct-sign-before">5</characteristic>
            <characteristic name="Empty" typeId="ct-empty-before"/>
          </characteristics>
        </profile>
        <profile name="2" typeId="pt-before" typeName="Before" hidden="false" id="156b-dd31-bc92-e7e0">
          <characteristics>
            <characteristic name="Dice" typeId="ct-dice-before">2D6+6-1</characteristic>
            <characteristic name="Eval" typeId="ct-eval-before"/>
            <characteristic name="Sign" typeId="ct-sign-before">-5</characteristic>
            <characteristic name="Empty" typeId="ct-empty-before">1</characteristic>
          </characteristics>
        </profile>
        <profile name="1" typeId="pt-after" typeName="After" hidden="false" id="c9b6-39b9-9771-2bad">
          <characteristics>
            <characteristic name="Dice" typeId="ct-dice">1D6+6+6+0</characteristic>
            <characteristic name="Eval" typeId="ct-eval">6+6+6+0</characteristic>
            <characteristic name="Sign" typeId="ct-sign">5</characteristic>
            <characteristic name="Empty" typeId="ct-empty"/>
          </characteristics>
        </profile>
        <profile name="2" typeId="pt-after" typeName="After" hidden="false" id="c600-d594-5436-f7e6">
          <characteristics>
            <characteristic name="Dice" typeId="ct-dice">2D6+6-1</characteristic>
            <characteristic name="Eval" typeId="ct-eval"/>
            <characteristic name="Sign" typeId="ct-sign">-5</characteristic>
            <characteristic name="Empty" typeId="ct-empty">1</characteristic>
          </characteristics>
        </profile>
      </profiles>
    </selectionEntry>
  </selectionEntries>
  <profileTypes>
    <profileType name="Before" id="pt-before" hidden="false">
      <characteristicTypes>
        <characteristicType name="Dice" id="ct-dice-before"/>
        <characteristicType name="Eval" id="ct-eval-before"/>
        <characteristicType name="Sign" id="ct-sign-before"/>
        <characteristicType name="Empty" id="ct-empty-before"/>
      </characteristicTypes>
    </profileType>
    <profileType name="After" id="pt-after" hidden="false">
      <characteristicTypes>
        <characteristicType name="Dice" id="ct-dice">
          <formatRules>
            <formatRule match="1D" replace="D"/>
            <formatRule match="[+]0"/>
            <formatRule match="(([+-]\d+){2,})" replace="$0|eval|sign"/>
          </formatRules>
        </characteristicType>
        <characteristicType name="Eval" id="ct-eval">
          <formatRules>
            <formatRule replace="$0|eval"/>
          </formatRules>
        </characteristicType>
        <characteristicType name="Sign" id="ct-sign">
          <formatRules>
            <formatRule replace="$0|sign"/>
          </formatRules>
        </characteristicType>
        <characteristicType name="Empty" id="ct-empty">
          <formatRules>
            <formatRule match="^$" replace="-"/>
          </formatRules>
        </characteristicType>
      </characteristicTypes>
    </profileType>
  </profileTypes>
</gameSystem>
