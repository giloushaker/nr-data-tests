<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<gameSystem id="sys-4058-2b81-045c-8949" name="test-action-buttons" battleScribeVersion="2.03" revision="1" type="gameSystem" xmlns="http://www.battlescribe.net/schema/gameSystemSchema">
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
    <selectionEntry type="upgrade" import="true" name="Action Buttons" hidden="false" id="3377-8c8f-2fdc-150a" defaultAmount="1">
      <selectionEntries>
        <selectionEntry type="upgrade" import="true" name="Bank" hidden="false" id="45dd-58fd-a2dd-07a4" defaultAmount="1000" sortIndex="1">
          <constraints>
            <constraint type="max" value="-1" field="selections" scope="parent" shared="true" id="0551-3e8f-9802-eed2" includeChildSelections="false" automatic="true"/>
            <constraint type="min" value="-1" field="selections" scope="parent" shared="true" id="57a4-b901-951d-0b3e" includeChildSelections="false" automatic="true"/>
          </constraints>
          <modifierGroups>
            <modifierGroup type="and">
              <modifiers>
                <modifier type="set" value="0" field="0551-3e8f-9802-eed2"/>
                <modifier type="increment" value="1" field="0551-3e8f-9802-eed2">
                  <repeats>
                    <repeat value="1" repeats="1" field="selections" scope="parent" childId="45dd-58fd-a2dd-07a4" shared="true" roundUp="false"/>
                  </repeats>
                </modifier>
                <modifier type="decrement" value="1" field="0551-3e8f-9802-eed2">
                  <repeats>
                    <repeat value="1" repeats="1" field="selections" scope="parent" childId="c9cf-7668-6b56-80b3" shared="true" roundUp="false"/>
                  </repeats>
                </modifier>
              </modifiers>
              <conditions>
                <condition type="atLeast" value="1" field="selections" scope="parent" childId="849e-b044-6c89-2197" shared="true"/>
              </conditions>
              <comment>Deduct</comment>
            </modifierGroup>
            <modifierGroup type="and">
              <modifiers>
                <modifier type="set" value="0" field="57a4-b901-951d-0b3e"/>
                <modifier type="increment" value="1" field="57a4-b901-951d-0b3e">
                  <repeats>
                    <repeat value="1" repeats="1" field="selections" scope="parent" childId="45dd-58fd-a2dd-07a4" shared="true" roundUp="false"/>
                    <repeat value="1" repeats="1" field="selections" scope="parent" childId="c9cf-7668-6b56-80b3" shared="true" roundUp="false"/>
                  </repeats>
                </modifier>
              </modifiers>
              <conditions>
                <condition type="atLeast" value="1" field="selections" scope="parent" childId="1f12-cb3b-ca26-0524" shared="true"/>
              </conditions>
              <comment>Refund</comment>
            </modifierGroup>
          </modifierGroups>
        </selectionEntry>
        <selectionEntry type="upgrade" import="true" name="Difference" hidden="false" id="c9cf-7668-6b56-80b3" defaultAmount="200" sortIndex="2"/>
      </selectionEntries>
      <selectionEntryGroups>
        <selectionEntryGroup name="Actions" id="196f-e8f1-4794-5218" hidden="false">
          <selectionEntries>
            <selectionEntry type="upgrade" import="true" name="Deduct" hidden="false" id="849e-b044-6c89-2197">
              <constraints>
                <constraint type="max" value="1" field="selections" scope="parent" shared="true" id="118c-9abd-969a-e4da" includeChildSelections="false" automatic="true"/>
              </constraints>
              <modifiers>
                <modifier type="set" value="0" field="118c-9abd-969a-e4da">
                  <conditions>
                    <condition type="atLeast" value="1" field="selections" scope="parent" childId="849e-b044-6c89-2197" shared="true" includeChildSelections="false"/>
                  </conditions>
                </modifier>
              </modifiers>
            </selectionEntry>
            <selectionEntry type="upgrade" import="true" name="Refund" hidden="false" id="1f12-cb3b-ca26-0524">
              <constraints>
                <constraint type="max" value="1" field="selections" scope="parent" shared="true" id="258b-bf6c-e241-9bc3" includeChildSelections="false" automatic="true"/>
              </constraints>
              <modifiers>
                <modifier type="set" value="0" field="258b-bf6c-e241-9bc3">
                  <conditions>
                    <condition type="atLeast" value="1" field="selections" scope="parent" childId="1f12-cb3b-ca26-0524" shared="true" includeChildSelections="false"/>
                  </conditions>
                </modifier>
              </modifiers>
            </selectionEntry>
          </selectionEntries>
        </selectionEntryGroup>
      </selectionEntryGroups>
    </selectionEntry>
  </selectionEntries>
</gameSystem>
