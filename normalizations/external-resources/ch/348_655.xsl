<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
  <!--
      Mapping für 655 und 348.
      WICHTIG: Diese Liste ist NICHT VOLLSTÄNDIG. Sie enthält nur Begriffe, die kein `$$g` enthalten,
      also über `$$a` allein zuordenbar sind.
  -->
  <xsl:variable name="fields655" as="map(*)">
    <xsl:map>
      <xsl:map-entry key="'Adressbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Adressbuch</subfield>
          <subfield code="0">(DE-588)4141451-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Altkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Altkarte</subfield>
          <subfield code="0">(DE-588)4611904-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Amtliche Publikation'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Amtliche Publikation</subfield>
          <subfield code="0">(DE-588)4142300-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Animationsfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Animationsfilm</subfield>
          <subfield code="0">(DE-588)4142484-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Anleitung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Anleitung</subfield>
          <subfield code="0">(DE-588)4142527-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Anthologie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Anthologie</subfield>
          <subfield code="0">(DE-588)4002214-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Antiquariatskatalog'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Antiquariatskatalog</subfield>
          <subfield code="0">(DE-588)4142738-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Anzeigenblatt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Anzeigenblatt</subfield>
          <subfield code="0">(DE-588)4142761-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Atlas'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Atlas</subfield>
          <subfield code="0">(DE-588)4143303-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Amateurfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Amateurfilm</subfield>
          <subfield code="0">(DE-588)4132119-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Aufgabensammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Aufgabensammlung</subfield>
          <subfield code="0">(DE-588)4143389-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Aufsatzsammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Aufsatzsammlung</subfield>
          <subfield code="0">(DE-588)4143413-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Auktionskatalog'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Auktionskatalog</subfield>
          <subfield code="0">(DE-588)4143482-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Ausstellungskatalog'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Ausstellungskatalog</subfield>
          <subfield code="0">(DE-588)4135467-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Autobiografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Autobiografie</subfield>
          <subfield code="0">(DE-588)4003939-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Backbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Backbuch</subfield>
          <subfield code="0">(DE-588)1071926306</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Beispielsammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Beispielsammlung</subfield>
          <subfield code="0">(DE-588)4144384-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bericht'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bericht</subfield>
          <subfield code="0">(DE-588)4128022-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bestimmungsbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bestimmungsbuch</subfield>
          <subfield code="0">(DE-588)4144950-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bibliografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bibliografie</subfield>
          <subfield code="0">(DE-588)4006432-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bild'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bild</subfield>
          <subfield code="0">(DE-588)4006568-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bildband'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bildband</subfield>
          <subfield code="0">(DE-588)4145395-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bilderbogen'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bilderbogen</subfield>
          <subfield code="0">(DE-588)4145402-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bilderbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bilderbuch</subfield>
          <subfield code="0">(DE-588)4006604-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bildkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bildkarte</subfield>
          <subfield code="0">(DE-588)4744722-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bildwörterbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bildwörterbuch</subfield>
          <subfield code="0">(DE-588)4145505-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Biografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Biografie</subfield>
          <subfield code="0">(DE-588)4006804-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Blindendruck'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Blindendruck</subfield>
          <subfield code="0">(DE-588)4282504-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Brettspiel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Brettspiel</subfield>
          <subfield code="0">(DE-588)4137590-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Brief'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Brief</subfield>
          <subfield code="0">(DE-588)4008240-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Briefsammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Briefsammlung</subfield>
          <subfield code="0">(DE-588)4146609-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bühnenmanuskript'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bühnenmanuskript</subfield>
          <subfield code="0">(DE-588)1202575048</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Buntpapier'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Buntpapier</subfield>
          <subfield code="0">(DE-588)4009080-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Checkliste'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Checkliste</subfield>
          <subfield code="0">(DE-588)4398750-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Comic'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Comic</subfield>
          <subfield code="0">(DE-588)4010427-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Datenbank'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Datenbank</subfield>
          <subfield code="0">(DE-588)4011119-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Datensammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Datensammlung</subfield>
          <subfield code="0">(DE-588)4148875-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Diagramm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Diagramm</subfield>
          <subfield code="0">(DE-588)4012044-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Digitale Edition'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Digitale Edition</subfield>
          <subfield code="0">(DE-588)1212244893</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Diskografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Diskografie</subfield>
          <subfield code="0">(DE-588)7504297-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Dissertation, Alter Druck'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Dissertation, Alter Druck</subfield>
          <subfield code="0">(DE-588)125354915X</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Dokumentarfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Dokumentarfilm</subfield>
          <subfield code="0">(DE-588)4012653-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Drehbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Drehbuch</subfield>
          <subfield code="0">(DE-588)4127976-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Edeldruck'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Edeldruck</subfield>
          <subfield code="0">(DE-588)1392628822</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Einblattdruck'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Einblattdruck</subfield>
          <subfield code="0">(DE-588)4151236-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Einführung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Einführung</subfield>
          <subfield code="0">(DE-588)4151278-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Entscheidungssammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Entscheidungssammlung</subfield>
          <subfield code="0">(DE-588)4152408-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Enzyklopädie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Enzyklopädie</subfield>
          <subfield code="0">(DE-588)4014986-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Erlebnisbericht'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Erlebnisbericht</subfield>
          <subfield code="0">(DE-588)4133254-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Erweiterung &lt;Spiel&gt;'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Erweiterung &lt;Spiel&gt;</subfield>
          <subfield code="0">(DE-588)1325934887</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Exlibris'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Exlibris</subfield>
          <subfield code="0">(DE-588)4015985-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fachkunde'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fachkunde</subfield>
          <subfield code="0">(DE-588)4153488-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fahrplan'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fahrplan</subfield>
          <subfield code="0">(DE-588)4153563-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Faksimile'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Faksimile</subfield>
          <subfield code="0">(DE-588)4153591-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fallsammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fallsammlung</subfield>
          <subfield code="0">(DE-588)4153616-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fallstudiensammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fallstudiensammlung</subfield>
          <subfield code="0">(DE-588)4522595-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fernsehfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fernsehfilm</subfield>
          <subfield code="0">(DE-588)4154054-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fernsehsendung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fernsehsendung</subfield>
          <subfield code="0">(DE-588)4016842-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fernsehserie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fernsehserie</subfield>
          <subfield code="0">(DE-588)4154072-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Festschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Festschrift</subfield>
          <subfield code="0">(DE-588)4016928-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fiktionale Darstellung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fiktionale Darstellung</subfield>
          <subfield code="0">(DE-588)1071854844</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Film'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Film</subfield>
          <subfield code="0">(DE-588)4017102-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Filmografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Filmografie</subfield>
          <subfield code="0">(DE-588)7507244-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Flugblatt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Flugblatt</subfield>
          <subfield code="0">(DE-588)4071280-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Flugschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Flugschrift</subfield>
          <subfield code="0">(DE-588)4154770-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Formelsammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Formelsammlung</subfield>
          <subfield code="0">(DE-588)4155008-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Formularsammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Formularsammlung</subfield>
          <subfield code="0">(DE-588)4155034-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Forschungsbericht'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Forschungsbericht</subfield>
          <subfield code="0">(DE-588)4155043-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Forschungsdaten'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Forschungsdaten</subfield>
          <subfield code="0">(DE-588)1098579690</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fotobuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fotobuch</subfield>
          <subfield code="0">(DE-588)7660057-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fotografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fotografie</subfield>
          <subfield code="0">(DE-588)4045895-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fundstellenverzeichnis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fundstellenverzeichnis</subfield>
          <subfield code="0">(DE-588)4155642-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Führer'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Führer</subfield>
          <subfield code="0">(DE-588)4155569-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Gebetbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Gebetbuch</subfield>
          <subfield code="0">(DE-588)4019515-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Gemälde'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Gemälde</subfield>
          <subfield code="0">(DE-588)4122164-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Genealogische Tafel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Genealogische Tafel</subfield>
          <subfield code="0">(DE-588)4156582-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Gesangbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Gesangbuch</subfield>
          <subfield code="0">(DE-588)4137651-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Gesetzesmaterialien'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Gesetzesmaterialien</subfield>
          <subfield code="0">(DE-588)1119181364</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Gespräch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Gespräch</subfield>
          <subfield code="0">(DE-588)4020713-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Getränkekarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Getränkekarte</subfield>
          <subfield code="0">(DE-588)4157183-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Globus'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Globus</subfield>
          <subfield code="0">(DE-588)4157633-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Grafik'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Grafik</subfield>
          <subfield code="0">(DE-588)4021845-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Graphic Novel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Graphic Novel</subfield>
          <subfield code="0">(DE-588)7658564-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Graphzine'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Graphzine</subfield>
          <subfield code="0">(DE-588)1032889837</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Grünbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Grünbuch</subfield>
          <subfield code="0">(DE-588)7619734-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Haushaltsplan'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Haushaltsplan</subfield>
          <subfield code="0">(DE-588)4072349-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Hochschulschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Hochschulschrift</subfield>
          <subfield code="0">(DE-588)4113937-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Humoristische Darstellung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Humoristische Darstellung</subfield>
          <subfield code="0">(DE-588)4160799-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Hörbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Hörbuch</subfield>
          <subfield code="0">(DE-588)4329497-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Hörspiel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Hörspiel</subfield>
          <subfield code="0">(DE-588)4025435-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Hybridspiel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Hybridspiel</subfield>
          <subfield code="0">(DE-588)1325932914</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Industriefilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Industriefilm</subfield>
          <subfield code="0">(DE-588)4248464-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Interview'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Interview</subfield>
          <subfield code="0">(DE-588)4027503-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Inventar'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Inventar</subfield>
          <subfield code="0">(DE-588)4027540-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Jugendbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Jugendbuch</subfield>
          <subfield code="0">(DE-588)4306252-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Jugendfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Jugendfilm</subfield>
          <subfield code="0">(DE-588)4214004-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Jugendsachbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Jugendsachbuch</subfield>
          <subfield code="0">(DE-588)4028933-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kalender'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kalender</subfield>
          <subfield code="0">(DE-588)4029290-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kamishibai'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kamishibai</subfield>
          <subfield code="0">(DE-588)7500391-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Karikatur'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Karikatur</subfield>
          <subfield code="0">(DE-588)4029670-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Karte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Karte</subfield>
          <subfield code="0">(DE-588)4029783-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Katalog'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Katalog</subfield>
          <subfield code="0">(DE-588)4163417-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Katechismus'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Katechismus</subfield>
          <subfield code="0">(DE-588)4131748-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kinderbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kinderbuch</subfield>
          <subfield code="0">(DE-588)4303251-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kinderfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kinderfilm</subfield>
          <subfield code="0">(DE-588)4163815-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kindersachbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kindersachbuch</subfield>
          <subfield code="0">(DE-588)4163854-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kochbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kochbuch</subfield>
          <subfield code="0">(DE-588)4114240-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kolumnensammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kolumnensammlung</subfield>
          <subfield code="0">(DE-588)1071862448</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kommentar'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kommentar</subfield>
          <subfield code="0">(DE-588)4136710-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Konferenzschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Konferenzschrift</subfield>
          <subfield code="0">(DE-588)1071861417</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Konkordanz'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Konkordanz</subfield>
          <subfield code="0">(DE-588)4165001-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Konzertzettel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Konzertzettel</subfield>
          <subfield code="0">(DE-588)1332430376</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kritische Ausgabe'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kritische Ausgabe</subfield>
          <subfield code="0">(DE-588)4165777-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kulturfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kulturfilm</subfield>
          <subfield code="0">(DE-588)1375959476</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kunstführer'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kunstführer</subfield>
          <subfield code="0">(DE-588)4166029-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kurzfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kurzfilm</subfield>
          <subfield code="0">(DE-588)4166233-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Künstlerbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Künstlerbuch</subfield>
          <subfield code="0">(DE-588)4229053-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Künstlerpostkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Künstlerpostkarte</subfield>
          <subfield code="0">(DE-588)4165892-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Laudatio'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Laudatio</subfield>
          <subfield code="0">(DE-588)4339326-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lehrbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lehrbuch</subfield>
          <subfield code="0">(DE-588)4123623-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lehrerhandbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lehrerhandbuch</subfield>
          <subfield code="0">(DE-588)4167168-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lehrfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lehrfilm</subfield>
          <subfield code="0">(DE-588)4167177-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lehr- und Lernressource'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lehr- und Lernressource</subfield>
          <subfield code="0">(DE-588)4074111-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lehrplan'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lehrplan</subfield>
          <subfield code="0">(DE-588)4035117-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Leichenpredigt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Leichenpredigt</subfield>
          <subfield code="0">(DE-588)4074117-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lernsoftware'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lernsoftware</subfield>
          <subfield code="0">(DE-588)4126464-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lesebuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lesebuch</subfield>
          <subfield code="0">(DE-588)4035435-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Libretto'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Libretto</subfield>
          <subfield code="0">(DE-588)4035588-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Liederbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Liederbuch</subfield>
          <subfield code="0">(DE-588)4167634-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Literaturbericht'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Literaturbericht</subfield>
          <subfield code="0">(DE-588)4167870-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lokalzeitung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lokalzeitung</subfield>
          <subfield code="0">(DE-588)4074317-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Massive Open Online Course'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Massive Open Online Course</subfield>
          <subfield code="0">(DE-588)107372798X</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Mehrsprachiges Wörterbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Mehrsprachiges Wörterbuch</subfield>
          <subfield code="0">(DE-588)4491366-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Menükarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Menükarte</subfield>
          <subfield code="0">(DE-588)1350087084</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Miniserie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Miniserie</subfield>
          <subfield code="0">(DE-588)1211117456</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Missale'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Missale</subfield>
          <subfield code="0">(DE-588)4170131-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Mitgliederverzeichnis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Mitgliederverzeichnis</subfield>
          <subfield code="0">(DE-588)4170173-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Modell'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Modell</subfield>
          <subfield code="0">(DE-588)4039798-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Monografische Reihe'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Monografische Reihe</subfield>
          <subfield code="0">(DE-588)4179998-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Nachruf'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Nachruf</subfield>
          <subfield code="0">(DE-588)4128540-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Norm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Norm</subfield>
          <subfield code="0">(DE-588)4419668-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Patentschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Patentschrift</subfield>
          <subfield code="0">(DE-588)4173536-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Persönliches Fotobuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Persönliches Fotobuch</subfield>
          <subfield code="0">(DE-588)1332426751</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Plakat'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Plakat</subfield>
          <subfield code="0">(DE-588)4046198-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Plan'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Plan</subfield>
          <subfield code="0">(DE-588)4188555-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Podcast'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Podcast</subfield>
          <subfield code="0">(DE-588)7527248-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Pop-up-Buch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Pop-up-Buch</subfield>
          <subfield code="0">(DE-588)1277766630</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Postkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Postkarte</subfield>
          <subfield code="0">(DE-588)4046902-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Praktikum'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Praktikum</subfield>
          <subfield code="0">(DE-588)4127380-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Predigt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Predigt</subfield>
          <subfield code="0">(DE-588)4047089-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Predigthilfe'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Predigthilfe</subfield>
          <subfield code="0">(DE-588)4175601-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Pressendruck'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Pressendruck</subfield>
          <subfield code="0">(DE-588)4159043-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Pressestimme'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Pressestimme</subfield>
          <subfield code="0">(DE-588)4175662-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Programmheft'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Programmheft</subfield>
          <subfield code="0">(DE-588)4373950-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Puzzle'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Puzzle</subfield>
          <subfield code="0">(DE-588)4124005-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Quelle'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Quelle</subfield>
          <subfield code="0">(DE-588)4135952-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Ratgeber'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Ratgeber</subfield>
          <subfield code="0">(DE-588)4048476-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Rede'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Rede</subfield>
          <subfield code="0">(DE-588)4048882-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Referateblatt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Referateblatt</subfield>
          <subfield code="0">(DE-588)4177322-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Regest'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Regest</subfield>
          <subfield code="0">(DE-588)4049007-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Regiebuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Regiebuch</subfield>
          <subfield code="0">(DE-588)4364687-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Regionalzeitung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Regionalzeitung</subfield>
          <subfield code="0">(DE-588)4177435-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Reisebericht'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Reisebericht</subfield>
          <subfield code="0">(DE-588)4076645-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Reportagensammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Reportagensammlung</subfield>
          <subfield code="0">(DE-588)107186257X</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Rezension'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Rezension</subfield>
          <subfield code="0">(DE-588)4049712-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Richtlinie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Richtlinie</subfield>
          <subfield code="0">(DE-588)4137814-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Rituale'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Rituale</subfield>
          <subfield code="0">(DE-588)4226660-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Röntgenbild'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Röntgenbild</subfield>
          <subfield code="0">(DE-588)4227590-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Rücklaufiges Wörterbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Rücklaufiges Wörterbuch</subfield>
          <subfield code="0">(DE-588)4178645-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Sachbilderbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Sachbilderbuch</subfield>
          <subfield code="0">(DE-588)4221860-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Sachcomic'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Sachcomic</subfield>
          <subfield code="0">(DE-588)1042847282</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Schaustellerblatt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Schaustellerblatt</subfield>
          <subfield code="0">(DE-588)1369452020</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Schematismus'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Schematismus</subfield>
          <subfield code="0">(DE-588)4179484-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Schriftprobe'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Schriftprobe</subfield>
          <subfield code="0">(DE-588)4138999-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Schulbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Schulbuch</subfield>
          <subfield code="0">(DE-588)4053458-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Schulprogramm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Schulprogramm</subfield>
          <subfield code="0">(DE-588)4077211-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Software'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Software</subfield>
          <subfield code="0">(DE-588)4055382-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Speisekarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Speisekarte</subfield>
          <subfield code="0">(DE-588)4056112-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Spiel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Spiel</subfield>
          <subfield code="0">(DE-588)4056218-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Spielesammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Spielesammlung</subfield>
          <subfield code="0">(DE-588)1325853615</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Spielfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Spielfilm</subfield>
          <subfield code="0">(DE-588)1286825091</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Spielplan'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Spielplan</subfield>
          <subfield code="0">(DE-588)4338943-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Sprachatlas'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Sprachatlas</subfield>
          <subfield code="0">(DE-588)4056446-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Sprachführer'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Sprachführer</subfield>
          <subfield code="0">(DE-588)4130010-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Sprachkurs &lt;Lehr- und Lernressource&gt;'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Sprachkurs &lt;Lehr- und Lernressource&gt;</subfield>
          <subfield code="0">(DE-588)1402554532</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Stadtplan'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Stadtplan</subfield>
          <subfield code="0">(DE-588)4129845-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Statistik'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Statistik</subfield>
          <subfield code="0">(DE-588)4056995-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Stummfilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Stummfilm</subfield>
          <subfield code="0">(DE-588)4058257-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Stundenbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Stundenbuch</subfield>
          <subfield code="0">(DE-588)4077984-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Tabelle'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Tabelle</subfield>
          <subfield code="0">(DE-588)4184303-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Tafel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Tafel</subfield>
          <subfield code="0">(DE-588)4184335-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Tagebuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Tagebuch</subfield>
          <subfield code="0">(DE-588)4058900-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Tarnschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Tarnschrift</subfield>
          <subfield code="0">(DE-588)4124290-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Technische Zeichnung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Technische Zeichnung</subfield>
          <subfield code="0">(DE-588)4133914-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Telefonbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Telefonbuch</subfield>
          <subfield code="0">(DE-588)4184643-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Testmaterial'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Testmaterial</subfield>
          <subfield code="0">(DE-588)4184834-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Theaterstück'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Theaterstück</subfield>
          <subfield code="0">(DE-588)4304080-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Theaterzettel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Theaterzettel</subfield>
          <subfield code="0">(DE-588)4185060-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Thesaurus'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Thesaurus</subfield>
          <subfield code="0">(DE-588)4185172-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Umfrage'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Umfrage</subfield>
          <subfield code="0">(DE-588)4005227-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Unterrichtseinheit'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Unterrichtseinheit</subfield>
          <subfield code="0">(DE-588)4187074-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Urkunde'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Urkunde</subfield>
          <subfield code="0">(DE-588)4062132-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Vedute'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Vedute</subfield>
          <subfield code="0">(DE-588)4001393-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Verkaufskatalog'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Verkaufskatalog</subfield>
          <subfield code="0">(DE-588)4187788-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Verzeichnis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Verzeichnis</subfield>
          <subfield code="0">(DE-588)4188171-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Vorlesungsverzeichnis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Vorlesungsverzeichnis</subfield>
          <subfield code="0">(DE-588)4188684-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Wandkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Wandkarte</subfield>
          <subfield code="0">(DE-588)4124433-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Website'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Website</subfield>
          <subfield code="0">(DE-588)4596172-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Weltkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Weltkarte</subfield>
          <subfield code="0">(DE-588)4065368-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Werbefilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Werbefilm</subfield>
          <subfield code="0">(DE-588)4189637-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Werkverzeichnis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Werkverzeichnis</subfield>
          <subfield code="0">(DE-588)4189680-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Wochenschau'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Wochenschau</subfield>
          <subfield code="0">(DE-588)4190144-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Wörterbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Wörterbuch</subfield>
          <subfield code="0">(DE-588)4066724-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zeichnung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zeichnung</subfield>
          <subfield code="0">(DE-588)4127900-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zeitschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zeitschrift</subfield>
          <subfield code="0">(DE-588)4067488-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zeittafel'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zeittafel</subfield>
          <subfield code="0">(DE-588)4190631-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zeitung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zeitung</subfield>
          <subfield code="0">(DE-588)4067510-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zitatensammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zitatensammlung</subfield>
          <subfield code="0">(DE-588)4117724-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Übungssammlung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Übungssammlung</subfield>
          <subfield code="0">(DE-588)4222208-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Blu-Ray Audio'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Blu-Ray Audio</subfield>
          <subfield code="0">(DE-588)1070506834</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Blu-Ray-Disc'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Blu-Ray-Disc</subfield>
          <subfield code="0">(DE-588)7597887-8</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'CD'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">CD</subfield>
          <subfield code="0">(DE-588)4522869-3</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'CD-ROM'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">CD-ROM</subfield>
          <subfield code="0">(DE-588)4139307-7</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Diskette'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Diskette</subfield>
          <subfield code="0">(DE-588)4122115-1</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'DualDisc'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">DualDisc</subfield>
          <subfield code="0">(DE-588)1070507407</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'DVD-Audio'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">DVD-Audio</subfield>
          <subfield code="0">(DE-588)4585129-3</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'DVD-ROM'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">DVD-ROM</subfield>
          <subfield code="0">(DE-588)4585131-1</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'DVD-Video'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">DVD-Video</subfield>
          <subfield code="0">(DE-588)4585125-6</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'microSD-Karte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">microSD-Karte</subfield>
          <subfield code="0">(DE-588)1082509663</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Schallplatte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Schallplatte</subfield>
          <subfield code="0">(DE-588)4052032-8</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'SD-Karte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">SD-Karte</subfield>
          <subfield code="0">(DE-588)1082509396</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Ultra HD Blu-ray'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Ultra HD Blu-ray</subfield>
          <subfield code="0">(DE-588)1261605802</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'USB-Stick'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">USB-Stick</subfield>
          <subfield code="0">(DE-588)4770596-6</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Abschrift'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Abschrift</subfield>
          <subfield code="0">(DE-588)4279136-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Akte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Akte</subfield>
          <subfield code="0">(DE-588)4000925-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Album'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Album</subfield>
          <subfield code="0">(DE-588)4543648-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Ansichtspostkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Ansichtspostkarte</subfield>
          <subfield code="0">(DE-588)4122800-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Aquarell'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Aquarell</subfield>
          <subfield code="0">(DE-588)4002511-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Arbeitsbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Arbeitsbuch</subfield>
          <subfield code="0">(DE-588)4259386-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Architekturmodell'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Architekturmodell</subfield>
          <subfield code="0">(DE-588)4128638-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Arzneiverordnung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Arzneiverordnung</subfield>
          <subfield code="0">(DE-588)4120926-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Audiodatei'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Audiodatei</subfield>
          <subfield code="0">(DE-588)7658708-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Ausweis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Ausweis</subfield>
          <subfield code="0">(DE-588)4191610-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Autograf'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Autograf</subfield>
          <subfield code="0">(DE-588)4003942-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Bestand'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Bestand</subfield>
          <subfield code="0">(DE-588)4442471-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Briefmarke'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Briefmarke</subfield>
          <subfield code="0">(DE-588)4008242-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Briefumschlag'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Briefumschlag</subfield>
          <subfield code="0">(DE-588)4146614-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Buchrolle'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Buchrolle</subfield>
          <subfield code="0">(DE-588)4146829-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Collage'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Collage</subfield>
          <subfield code="0">(DE-588)4010384-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Cyanotypie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Cyanotypie</subfield>
          <subfield code="0">(DE-588)7623236-0</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Dia'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Dia</subfield>
          <subfield code="0">(DE-588)4149435-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Digitale Fotografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Digitale Fotografie</subfield>
          <subfield code="0">(DE-588)4763160-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Diplom'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Diplom</subfield>
          <subfield code="0">(DE-588)4012398-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Dokument'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Dokument</subfield>
          <subfield code="0">(DE-588)4139988-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Druckform'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Druckform</subfield>
          <subfield code="0">(DE-588)4323939-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Druckgrafik'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Druckgrafik</subfield>
          <subfield code="0">(DE-588)4113357-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Druckstock'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Druckstock</subfield>
          <subfield code="0">(DE-588)4328235-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Druckwerk'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Druckwerk</subfield>
          <subfield code="0">(DE-588)4013134-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'E-Mail'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">E-Mail</subfield>
          <subfield code="0">(DE-588)4191427-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Einklebebuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Einklebebuch</subfield>
          <subfield code="0">(DE-588)7645451-4</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Eintrittskarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Eintrittskarte</subfield>
          <subfield code="0">(DE-588)4351606-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fahrausweis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fahrausweis</subfield>
          <subfield code="0">(DE-588)4240942-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Feldpostkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Feldpostkarte</subfield>
          <subfield code="0">(DE-588)4153941-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fernschreiben'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fernschreiben</subfield>
          <subfield code="0">(DE-588)4113541-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Festplatte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Festplatte</subfield>
          <subfield code="0">(DE-588)4192018-1</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Flipchart'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Flipchart</subfield>
          <subfield code="0">(DE-588)4273598-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Flugticket'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Flugticket</subfield>
          <subfield code="0">(DE-588)4738711-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Fotoalbum'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Fotoalbum</subfield>
          <subfield code="0"> (DE-588)4219550-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Geburtstagskarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Geburtstagskarte</subfield>
          <subfield code="0">(DE-588)4748271-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Glückwunschkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Glückwunschkarte</subfield>
          <subfield code="0">(DE-588)4748271-0</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Gästebuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Gästebuch</subfield>
          <subfield code="0">(DE-588)4019070-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Haushaltsbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Haushaltsbuch</subfield>
          <subfield code="0">(DE-588)4300106-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Heft'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Heft</subfield>
          <subfield code="0">(DE-588)4704591-7</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Holzschnitt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Holzschnitt</subfield>
          <subfield code="0">(DE-588)4025736-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Ikone'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Ikone</subfield>
          <subfield code="0">(DE-588)4026532-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kartei'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kartei</subfield>
          <subfield code="0">(DE-588)4131736-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kontoauszug'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kontoauszug</subfield>
          <subfield code="0">(DE-588)4424404-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Kupferstich'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Kupferstich</subfield>
          <subfield code="0">(DE-588)4033760-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lebensdokument'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lebensdokument</subfield>
          <subfield code="0">(DE-588)1132596882</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Leporello'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Leporello</subfield>
          <subfield code="0">(DE-588)7548801-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Lithografie'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Lithografie</subfield>
          <subfield code="0">(DE-588)4036042-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Manuskript'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Manuskript</subfield>
          <subfield code="0">(DE-588)4126273-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Mikrofiche'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Mikrofiche</subfield>
          <subfield code="0">(DE-588)4169814-9</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Mikrofilm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Mikrofilm</subfield>
          <subfield code="0">(DE-588)4039211-9</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Mini-Disc'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Mini-Disc</subfield>
          <subfield code="0">(DE-588)4644982-6</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Münze'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Münze</subfield>
          <subfield code="0">(DE-588)4040629-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Notizbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Notizbuch</subfield>
          <subfield code="0">(DE-588)4225695-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Orden &lt;Ehrenzeichen&gt;'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Orden &lt;Ehrenzeichen&gt;</subfield>
          <subfield code="0">(DE-588)4043727-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Pass'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Pass</subfield>
          <subfield code="0">(DE-588)4049302-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Phonographenzylinder'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Phonographenzylinder</subfield>
          <subfield code="0">(DE-588)4536294-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Plastik'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Plastik</subfield>
          <subfield code="0">(DE-588)4046277-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Poesiealbum'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Poesiealbum</subfield>
          <subfield code="0">(DE-588)4205413-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Protokollbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Protokollbuch</subfield>
          <subfield code="0">(DE-588)4536018-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Quittung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Quittung</subfield>
          <subfield code="0">(DE-588)4144097-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Radierung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Radierung</subfield>
          <subfield code="0">(DE-588)4048166-9</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Rechnung'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Rechnung</subfield>
          <subfield code="0">(DE-588)4246502-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Rechnungsbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Rechnungsbuch</subfield>
          <subfield code="0">(DE-588)4132625-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Rezeptur'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Rezeptur</subfield>
          <subfield code="0">(DE-588)4177965-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Schulheft'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Schulheft</subfield>
          <subfield code="0">(DE-588)4418102-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Siebdruck'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Siebdruck</subfield>
          <subfield code="0">(DE-588)4054827-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Skizze [Zeichnung]'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Skizze [Zeichnung]</subfield>
          <subfield code="0">(DE-588)4181668-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Skizzenbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Skizzenbuch</subfield>
          <subfield code="0">(DE-588)4055251-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Sonderdruck'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Sonderdruck</subfield>
          <subfield code="0">(DE-588)4242704-6</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Speicherkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Speicherkarte</subfield>
          <subfield code="0">(DE-588)4770594-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Stammbuch'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Stammbuch</subfield>
          <subfield code="0">(DE-588)4056896-97</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Telefax'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Telefax</subfield>
          <subfield code="0">(DE-588)4184642-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Telegramm'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Telegramm</subfield>
          <subfield code="0">(DE-588)4184647-3</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Terminkalender'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Terminkalender</subfield>
          <subfield code="0">(DE-588)4240226-8</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Todesanzeige'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Todesanzeige</subfield>
          <subfield code="0">(DE-588)4185595-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Tonband'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Tonband</subfield>
          <subfield code="0">(DE-588)4135867-3</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Tonkassette'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Tonkassette</subfield>
          <subfield code="0">(DE-588)4185685-5</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Totenmaske'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Totenmaske</subfield>
          <subfield code="0">(DE-588)4185766-5</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Typoskript'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Typoskript</subfield>
          <subfield code="0">(DE-588)4186519-4</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Vertrag'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Vertrag</subfield>
          <subfield code="0">(DE-588)4063270-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Videoband'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Videoband</subfield>
          <subfield code="0">(DE-588)4311637-1</subfield>
          <subfield code="2">gnd-carrier</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Visitenkarte'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Visitenkarte</subfield>
          <subfield code="0">(DE-588)4188409-7</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zeitungsausschnitt'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zeitungsausschnitt</subfield>
          <subfield code="0">(DE-588)4324081-1</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zettelkasten'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zettelkasten</subfield>
          <subfield code="0">(DE-588)1033469920</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Zeugnis'">
        <datafield tag="655" ind1=" " ind2="7">
          <subfield code="a">Zeugnis</subfield>
          <subfield code="0">(DE-588)4067707-2</subfield>
          <subfield code="2">gnd-content</subfield>
        </datafield>
      </xsl:map-entry>
    </xsl:map>
  </xsl:variable>
  <xsl:variable name="fields348" as="map(*)">
    <xsl:map>
      <xsl:map-entry key="'Aufführungsmaterial'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Aufführungsmaterial</subfield>
          <subfield code="0">(DE-588)1071243047</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Aufführungsmaterial'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Aufführungsmaterial</subfield>
          <subfield code="0">(DE-588)1071243047</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Direktionsstimme'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Direktionsstimme</subfield>
          <subfield code="0">(DE-588)4150129-9</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Klavierauszug'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Klavierauszug</subfield>
          <subfield code="0">(DE-588)4164058-5</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Klavierbearbeitung'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Klavierbearbeitung</subfield>
          <subfield code="0">(DE-588)1073935019</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Liederhandschrift'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Liederhandschrift</subfield>
          <subfield code="0">(DE-588)4135322-5</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Musikdruck'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Musikdruck</subfield>
          <subfield code="0">(DE-588)4075121-1</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Musikhandschrift'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Musikhandschrift</subfield>
          <subfield code="0">(DE-588)4040847-4</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Notenrolle'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Notenrolle</subfield>
          <subfield code="0">(DE-588)4172064-74</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Orgelauszug'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Orgelauszug</subfield>
          <subfield code="0">(DE-588)1209713322</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Particell'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Particell</subfield>
          <subfield code="0">(DE-588)1071331124</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Partitur'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Partitur</subfield>
          <subfield code="0">(DE-588)4173447-6</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Stimme, Musikalische Ausgabeform'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Stimme, Musikalische Ausgabeform</subfield>
          <subfield code="0">(DE-588)1071380443</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
      <xsl:map-entry key="'Chorpartitur'">
        <datafield tag="348" ind1=" " ind2=" ">
          <subfield code="a">Chorpartitur</subfield>
          <subfield code="0">(DE-588)1071413759</subfield>
          <subfield code="2">gnd-music</subfield>
        </datafield>
      </xsl:map-entry>
    </xsl:map>
  </xsl:variable>
</xsl:stylesheet>
