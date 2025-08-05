# Datenschutzkonzept

## BNHO‑Tumordokumentationssystem (KTDS)

> ⚠️ **Kommentar:** Dieses Dokument wurde unter Verwendung der Anforderungen der TMF sowie der Medizininformatik‑Initiative (MII) erstellt. Die Inhalte sollen eine umfassende und anpassbare Grundlage für ein Datenschutzkonzept für die BNHO‑Plattform OncoBridge liefern.

Stand: 07. August 2025 (Zeitzone Europe/Berlin).

---

## 1. Einleitung

### 1.1 Was ist der Inhalt dieses Dokuments?

Dieses Datenschutzkonzept beschreibt die datenschutzrechtlichen, organisatorischen und technischen Strukturen des BNHO‑Tumordokumentationssystems – nachfolgend KTDS genannt.  
Es dient der Information und Nachvollziehbarkeit für teilnehmende Praxen, Datenschutzbeauftragte, Systemadministratoren und alle mit dem Betrieb befassten Auftragsverarbeiter.  
Neben einer Beschreibung der technischen Systemarchitektur legt es fest, welche Teilnehmerrollen existieren, welche Rechte und Pflichten die Betroffenen haben, welche Schutzmaßnahmen implementiert sind und welche rechtlichen Grundlagen (insbesondere die DSGVO, das BDSG und länderspezifische Gesetze) maßgeblich sind.  

> ⚠️ **Kommentar:** Dieser Abschnitt sollte so gestaltet sein, dass neue Praxen und Aufsichtsbehörden schnell erkennen, was das KTDS ist und welche Datenschutzprinzipien zugrunde gelegt werden. Ergänzen Sie bei Bedarf weitere Stakeholder (z. B. Projektträger oder Forschungspartner).

### 1.2 Definition des BNHO KTDS

Das BNHO KTDS ist ein Tumordokumentationssystem, das der Bundesverband Niedergelassener Hämatologen und Onkologen (BNHO) für seine Mitglieder entwickelt hat. Ziel ist die strukturierte und praxisnahe Erfassung medizinischer Daten für die Teilnahme an onkologischen Netzwerken, Krebsregistern und Forschungsprojekten.  
Die Besonderheit des KTDS liegt in der Kombination aus:  
- **Einheitlicher Software:** Jede onkologische Praxis nutzt dieselbe Software, betrieben als isolierte Instanz. Dadurch kann jede Praxis ihre Dokumentationen unabhängig führen, ohne dass andere Praxen Einblick erhalten.  
- **Containerisierte Systemarchitektur:** Die Anwendungen werden in einem Docker‑Swarm‑Cluster orchestriert. Dies erlaubt eine effiziente Verwaltung der Instanzen und erleichtert das Rollout neuer Versionen.  
- **Klare Trennung von Datenklassen:** Identifizierende Daten (IDAT) werden strikt von medizinischen Daten (MDAT) getrennt. Für IDAT existiert eine eigene, technisch und organisatorisch abgeschottete Vertrauensstelle. MDAT verbleiben ausschließlich in der Praxisinstanz.  
- **Zukunftsorientierte Architektur:** Durch modulare Entwicklung und gemeinsame Updates können neue externe Projekte (z. B. Register, Forschungsnetzwerke) angebunden werden, ohne die bestehenden Datenschutzvorgaben zu verletzen.  

Um dies zu realisieren, erhält jede Praxis eine eigene, logisch und technisch abgeschottete Systemumgebung mit individuell verwalteter Datenbank, eigenem Webserver und separatem Zugriffskonzept. Ziel ist die größtmögliche Kontrolle und Datensouveränität auf Seiten der Praxen.

### 1.3 Darstellung der Medizininformatik‑Initiative

Die Medizininformatik‑Initiative (MII) des Bundesministeriums für Bildung und Forschung (BMBF) verfolgt das Ziel, medizinische Forschungsdaten bundesweit zu vernetzen. Hierzu gehören der Aufbau von Datenintegrationszentren (DIZ) an Kliniken, gemeinsame Datenmodelle (z. B. oBDS für onkologische Daten) und strenge Datenschutzkonzepte.  
Das KTDS orientiert sich an diesen Vorgaben, insbesondere an der Trennung von personenbezogenen und medizinischen Daten, an der Pseudonymisierung über Treuhandstellen und an der Notwendigkeit regelmäßiger Datenschutz-Folgeabschätzungen.  

> 💡 **Empfehlung:** Prüfen Sie, ob das KTDS formal an die MII angebunden werden soll. Falls ja, ergänzen Sie entsprechende Organisationsstrukturen (z. B. nationales Steuerungsgremium) und regulatorische Anforderungen (z. B. zentrale Codes, Consent‑Hub).

### 1.4 Aktueller Status und Grenzen des Konzepts

Zum Stichtag 07. August 2025 befindet sich das KTDS in der **Pretest‑Phase**:  
- Die Integration in lokale Praxisverwaltungssysteme wird final getestet.  
- Das Broad‑Consent‑Modul, mit dem Patient:innen eine weitreichende Nutzung ihrer Daten für Forschung freigeben können, befindet sich in Entwicklung.  
- Die Datenschutz-Folgeabschätzung (DSFA) wurde durchgeführt, befindet sich aber in finaler Abstimmung mit der Aufsichtsbehörde.  

Die Inhalte dieses Dokuments spiegeln den aktuellen Planungsstand wider. Änderungen können bis zur produktiven Inbetriebnahme erfolgen.

### 1.5 Weitere relevante Dokumente

- **TMF‑Datenschutzleitfaden (Version 2 oder aktueller):** Leitlinien für die datenschutzkonforme Gestaltung medizinischer Forschungsprojekte.  
- **B3S / ISO 27001:** Sicherheitsstandard für kritische Infrastrukturen und Rechenzentren.  
- **Onkologischer Basisdatensatz (oBDS):** Definition der Mindestdatensätze für Tumordokumentationen.  
- **MII Governance‑Handbuch:** Beschreibt Gremien und Prozesse der Medizininformatik‑Initiative.  

> ⚠️ **Kommentar:** Fügen Sie bei Bedarf weitere Dokumente hinzu (z. B. Landesdatenschutzhandbücher oder spezifische Registeranforderungen).

### 1.6 Begriffsbestimmungen

#### 1.6.1 Nutzungsinteressent

Institution (Praxis, MVZ, Register), die das KTDS einsetzen möchte.

#### 1.6.2 Antragsteller

Person oder Organisation, die eine Datenanalyse oder Datenherausgabe beantragt (z. B. Wissenschaftler, Register).

#### 1.6.3 DIZ‑Standort

Ein Datenintegrationszentrum der MII, das als Knotenpunkt für den Datenaustausch und die Harmonisierung von Datenstrukturen dient.

#### 1.6.4 Potenzielle Geber

Praxis oder Einrichtung, die Daten in das KTDS einspeist (z. B. Labor, Tumorzentrum).  
> 💡 **Hinweis:** Bei potenziellen Gebern außerhalb der BNHO‑Praxis ist zu prüfen, ob ein eigener Auftragsverarbeitungsvertrag erforderlich ist.

#### 1.6.5 Übergreifende Treuhandstelle

Organisation (hier die SySpark GmbH), die für die Verwaltung identifizierender Daten (IDAT), die Pseudonymisierung und die Rückschlüsselung verantwortlich ist.

---

## 2. Rollenstruktur und Verantwortung

Die Verantwortung nach DSGVO liegt bei der jeweiligen Praxis als verantwortliche Stelle. Die weiteren Akteure übernehmen Aufgaben als Auftragsverarbeiter bzw. Treuhänder:

- **BNHO e.V.:** Koordiniert Entwicklung, Governance und strategische Weiterentwicklung.  
- **WINHO GmbH:** Stellt die Software bereit (Hosting und Deployment).  
- **MedicalSyn GmbH:** Entwickelt das System, betreibt die technische Infrastruktur und stellt Support bereit.  
- **SySpark GmbH:** Übernimmt als Vertrauensstelle die Pseudonymisierung der IDAT und deren Verwaltung.  
- **Praxis:** Verantwortliche Stelle für die Verarbeitung der Patientendaten, Ansprechpartner für Betroffene.  
- **Datenschutzbeauftragte (DSB):** Jede Praxis benennt einen DSB, der die Einhaltung der datenschutzrechtlichen Vorgaben überwacht.  
- **Datenschutzaufsichtsbehörde:** Prüft die Einhaltung der Datenschutzgesetze und genehmigt ggf. das Konzept.  

Für die Zusammenarbeit wird ein Auftragsverarbeitungsvertrag (AVV) zwischen BNHO/WINHO/MedicalSyn/SySpark und der Praxis abgeschlossen. Dieser regelt insbesondere die Zuständigkeit bei Datenschutzverstößen und sichert die gemeinsame Verantwortung aller Parteien zu.

> ⚠️ **Kommentar:** Der AVV sollte (in einem separaten Dokument) die technischen und organisatorischen Maßnahmen (TOMs) der Dienstleister detailliert aufführen und Haftungsfragen klären.

**Nutzung des KTDS durch die Praxen**  
Das KTDS wird wie ein Praxisverwaltungssystem genutzt. Für die Speicherung der behandlungsnotwendigen Daten ist keine gesonderte Einwilligung erforderlich (Behandlungsvertrag). Erst wenn Daten exportiert oder Dritten (z. B. Forschungsprojekten, Registern) zur Verfügung gestellt werden sollen, ist eine Einwilligung oder eine gesetzliche Grundlage erforderlich.  
Die Praxis informiert die Patient:innen über die Verarbeitung und nimmt das KTDS in ihr Verzeichnis der Verarbeitungstätigkeiten auf.

---

## 3. Anwendungsfälle und Zwecke der Datenverarbeitung

### 3.1 Machbarkeitsanfragen

**Zweck:** Überprüfen, ob die Teilnahme an einer Studie oder Analyse mit den vorhandenen Daten möglich ist, ohne personenbezogene Daten offenzulegen.  
**Prozess:** Die Praxis oder ein Register stellt eine Machbarkeitsanfrage. Die KTDS‑Instanz generiert aus den MDAT eine pseudonymisierte Abfrage und liefert aggregierte Ergebnisse (z. B. Zählungen) zurück. IDAT werden dabei nicht exportiert.  
**Rechtsgrundlage:** Art. 6 Abs. 1 lit. e DSGVO (öffentliches Interesse im Gesundheitsbereich) i. V. m. Art. 9 Abs. 2 lit. j DSGVO (Forschung).  
**TOMs:**  
- Alle Anfragen laufen über eine verschlüsselte API  
- Authentifizierung durch Schlüssel  
- Vollständige Protokollierung  

> 💡 **Hinweis:** Definieren Sie Grenzen der Machbarkeitsanfrage (z. B. maximal zulässige Granularität der Daten) in einer SOP.

### 3.2 Verteilte Analysen

**Zweck:** Durchführung statistischer Analysen auf Basis pseudonymisierter Daten über mehrere Praxen hinweg, ohne dass individuelle Daten die Praxis verlassen.  
**Prozess:** Für eine Studie werden Analyseprogramme (z. B. R‑Skripte) containerisiert und an die Praxen verteilt. Diese führen die Analyse lokal auf MDAT aus; Ergebnisse werden pseudonymisiert zurückgespielt und zentral aggregiert.  
**Rechtsgrundlage:** Art. 9 Abs. 2 lit. j DSGVO (wissenschaftliche Forschung) oder ein entsprechendes Landesgesetz.  
**TOMs:**  
- Containerlaufzeit begrenzt  
- Kein Internetzugriff  
- Vollständige Protokollierung  
- Ergebnisüberprüfung durch unabhängige Instanz  

> 🔍 **Kommentar:** Eine DSFA für verteilte Analysen ist erforderlich, insbesondere hinsichtlich Rückrechenrisiken aus aggregierten Daten.

### 3.3 Daten‑Herausgaben

**Zweck:** Bereitstellung von Daten für Register, Forschung oder Qualitätssicherung.  
**Prozess:** Bei einer freigegebenen Anfrage exportiert die Praxis pseudonymisierte (oder anonymisierte) Datensätze. Eine Re‑Identifikation ist nicht ohne die Vertrauensstelle möglich.  
**Rechtsgrundlage:** Art. 6 Abs. 1 lit. a DSGVO (Einwilligung) oder gesetzliche Grundlage (z. B. Krebsregistermeldungen).  
**TOMs:**  
- Exportdatei digital signiert  
- Verschlüsselung  
- Consent‑Check  
- Dokumentation der Herausgabe  

> 📌 **Hinweis:** Die Praxis bleibt verantwortliche Stelle; Einwilligungen müssen projektbezogen dokumentiert und widerrufbar sein (Broad Consent).

---

## 4. Rechtsgrundlagen

### 4.1 Anwendbares Recht

Das KTDS unterliegt einer Vielzahl von Rechtsvorschriften:  
- **Datenschutz‑Grundverordnung (DSGVO):** Grundlage für den Datenschutz in der EU; regelt Zweckbindung, Rechtsgrundlagen, Betroffenenrechte und technische Maßnahmen.  
- **Bundesdatenschutzgesetz (BDSG):** Nationale Ergänzung der DSGVO, insbesondere im Bereich Beschäftigtendatenschutz und Datenschutzbeauftragte.  
- **Landesdatenschutzgesetze:** Können spezifische Bestimmungen enthalten (z. B. Meldepflichten).  
- **Landeskrankenhausgesetze:** Reglementieren die Dokumentationspflicht in Kliniken; teilweise analog auf Praxen anwendbar.  
- **Sozialgesetzbuch (SGB V):** Enthält Regelungen zur Abrechnung und zur Meldung an Register.  
- **BGB & Berufsordnungen:** Ärztliche Schweigepflicht und Dokumentationspflicht.  

### 4.2 Anwendungsfälle und Rechtsgrundlagen

| Anwendungsfall             | Rechtsgrundlage                                                 |
|-----------------------------|-----------------------------------------------------------------|
| Machbarkeitsanfragen        | Art. 6 Abs. 1 lit. e DSGVO, Art. 9 Abs. 2 lit. j DSGVO          |
| Verteilte Analysen          | Art. 9 Abs. 2 lit. j DSGVO                                       |
| Daten‑Herausgaben           | Art. 6 Abs. 1 lit. a DSGVO oder spezialgesetzlich               |

> ⚠️ **Kommentar:** Prüfen Sie nationale oder regionale Spezialgesetze (z. B. landesrechtliche Meldepflichten), die zusätzliche Anforderungen definieren können.

---

## 5. Verantwortlichkeiten und Zuständigkeiten

Die Verantwortung verteilt sich je nach Anwendungsfall:

### 5.1 Machbarkeitsanfragen

- **Verantwortlicher:** Praxis  
- **Auftragsverarbeiter:** MedicalSyn, WINHO, SySpark  

### 5.2 Verteilte Analysen

- **Verantwortlicher:** Praxis  
- **Auftragsverarbeiter:** MedicalSyn, WINHO  
- **Treuhandstelle:** SySpark  

### 5.3 Daten‑Herausgaben

- **Verantwortlicher:** Praxis  
- **Auftragsverarbeiter:** MedicalSyn, SySpark  
- **Datenschutzbeauftragte:** überwachen die Einhaltung der DSGVO  

---

## 6. Beschreibung der Daten und Datenkategorien

### 6.1 Datenklassen

Die Daten im KTDS werden entsprechend dem onkologischen Basisdatensatz (oBDS) und der DSGVO in Klassen eingeteilt:  
- **IDAT (Identifizierende Daten):** Alle Daten, die eine unmittelbare Identifikation einer Patientin oder eines Patienten ermöglichen, z. B. Name, Vorname, Geburtsdatum, Versicherungsnummer, Adresse.  
- **MDAT (Medizinische Daten):** Diagnosen, Therapien, Tumorklassifikationen, Laborwerte, Einwilligungen und weitere Dokumentationsdaten, die keinen direkten Personenbezug herstellen.  
- **oBDS:** Der oBDS definiert Felder und Kodierungen für onkologische Basisdaten, an die sich das KTDS anlehnt.  
- **Logdaten:** Systemmetriken (verfügbare Zeiten, Fehlermeldungen, Zugriffsstatistiken), die ohne Personenbezug erfasst werden.  

### 6.2 Detaillierte Datenkategorien

#### 6.2.1 Identifizierende Daten (IDAT)

Basierend auf dem oBDS bestehen die IDAT aus:

| Feld                   | Bedeutung                                            |
|------------------------|------------------------------------------------------|
| Vor- und Nachname      | Offizielle Namen der Patientin/des Patienten         |
| Frühere Namen          | Frühere Nachnamen, Geburtsname, Namensvorsatz       |
| Titel, Namenszusatz    | Akademische Titel, Namensvorsätze                   |
| Geschlecht             | M/W/D/X/U (gemäß Patientenstammdaten)               |
| Geburtsdatum           | Tag, Monat, Jahr                                     |
| Adressdaten            | Straße, Hausnummer, PLZ, Ort, Land                   |
| Versicherungsdaten     | Versichertennummer, IKNR, Ersatzkennzeichen,<br/>Beihilfestatus, Krankenkassenname |

> 💡 **Kommentar:** Ergänzen Sie bei Bedarf weitere IDAT (z. B. Telefonnummer, E‑Mail) und definieren Sie, ob diese ebenfalls in der Vertrauensstelle gespeichert werden.

#### 6.2.2 Medizinische Daten (MDAT)

MDAT sind alle weiteren Informationen, die für Behandlung und Forschung relevant sind, z. B.:  
- Tumordokumentation (Tumorart, Stadium, Histologie, TNM, OP‑Daten)  
- Therapiedaten (Medikamente, Dosierungen, Strahlenpläne)  
- Verlauf und Monitoring (Follow‑Up, Rezidive, Nebenwirkungen)  
- Einwilligungen (Register, Forschung, Broad Consent)  

Diese Daten werden praxisindividuell gespeichert und nicht in der Vertrauensstelle vorgehalten.  

> ⚠️ **Kommentar:** Prüfen Sie, ob bestimmte MDAT (z. B. Radiologiebilder) in externe PACS ausgelagert werden – auch hierfür gelten separate Datenschutzbestimmungen.

#### 6.2.3 Logdaten

Erfasst werden ausschließlich technische Parameter wie:  
- Verfügbarkeit des Webservers, Ladezeiten, Fehlermeldungen  
- Nutzungsstatistiken (z. B. Anzahl der Logins), jedoch ohne Personenbezug  
- Backup‑ und Update‑Logs  

Diese Logdaten dienen der Systemstabilität und sind anonymisiert.

---

## 7. Technischer Aufbau

Um den Anforderungen der Praxen gerecht zu werden, wurde das KTDS als zentrale Online‑Plattform konzipiert. Dieser Ansatz erlaubt es, das System zentral zu aktualisieren, technisch zu betreuen und kontinuierlich zu überwachen, ohne den Betrieb in den Praxen zu beeinträchtigen.  
Bereitstellung: Die technische Infrastruktur wird von der MedicalSyn GmbH im Auftrag von BNHO/WINHO bereitgestellt. Das Rechenzentrum ist nach ISO/IEC 27001 zertifiziert (siehe Kapitel "Zertifiziertes Rechenzentrum" im Anhang) und befindet sich in der EU, sodass Daten nicht in Drittländer übertragen werden.  

**Containerarchitektur:**  
Die Plattform basiert auf einem Docker‑Swarm‑Cluster mit vorgeschaltetem Reverse‑Proxy. Jede Praxis erhält:  
- Eine eigene Subdomain mit SSL‑Zertifikat  
- Eine eigene Webanwendung (TDS‑Webserver) zur Erfassung der MDAT  
- Eine individuelle Datenbankinstanz (Mandantenfähigkeit)  
- Ein eigenes Docker‑Netzwerk, isoliert von anderen Praxen  

**IDAT‑Speicherung:**  
Personenidentifizierende Daten (IDAT) werden nicht auf diesem Server gespeichert, sondern auf einem separaten Server der Vertrauensstelle. Diese ist nicht öffentlich erreichbar und kann ausschließlich vom zentralen Plattformserver über eine interne, gesicherte Verbindung angesprochen werden.  

**Monitoring:**  
Die Systemverfügbarkeit wird über ein Monitoring‑Dashboard überwacht. Der GB WGV des BNHO erhält anonymisierte Logdaten, um die Nutzung zu analysieren und praxenübergreifende Verbesserungen anzustoßen.  

> ⚠️ **Kommentar:** Ergänzen Sie, ob Praxen Zugriff auf eigene Dashboards erhalten und wie die Monitoring‑Rollen ausgestaltet sind.

---

## 8. Trennung von Patientendaten

Die Verarbeitung der Patientendaten im KTDS erfolgt strikt getrennt nach identifizierenden Daten (IDAT) und medizinischen Daten (MDAT).

### 8.1 Identifizierende Daten (IDAT)

IDAT umfassen sämtliche personenbezogene Informationen, die eine direkte Identifikation einer Patientin oder eines Patienten ermöglichen (siehe Kapitel 6.2.1). Diese Daten werden ausschließlich in der Vertrauensstelle gespeichert und durch folgende Maßnahmen geschützt:  
- Systemadministration: Nur autorisierte Dienstleister (SySpark) haben Zugriff.  
- Firewall: SSH‑Zugang (Port 22) ist auf freigegebene IP‑Adressen beschränkt.  
- Authentifizierung: Zugriff nur mit Key‑/Passwort‑Kombination.  
- REST‑API: Nur über HTTPS (Port 443) erreichbar und nimmt ausschließlich Anfragen von zugelassenen KTDS‑Servern entgegen.  
- Individuelle Schlüssel: Jede Praxis erhält einen eigenen Zugangsschlüssel, der ausschließlich innerhalb der TDS‑Instanz hinterlegt wird.  
- Datenisolation: Die Vertrauensstelle speichert die IDAT aller Praxen gemeinsam, verhindert aber mithilfe von Authentifizierung und strengen Algorithmen Querverbindungen oder unautorisierte Zugriffe.  

### 8.2 Medizinische Daten (MDAT)

MDAT (siehe Kapitel 6.2.2) werden innerhalb der TDS‑Webserver‑Instanz der jeweiligen Praxis verarbeitet. Technische Maßnahmen:  
- Verschlüsselter Zugriff: Webinterface nur über HTTPS erreichbar.  
- Benutzerauthentifizierung: Benutzername/Passwort; Passwörter müssen Groß‑/Kleinschreibung, Sonderzeichen und mindestens 12 Zeichen enthalten.  
- Optionale Sicherheitsfunktionen:  
  - Account‑Sperrung bei zu vielen Fehlversuchen (Schutz vor Brute‑Force‑Angriffen)  
  - Zugriffsbeschränkung auf definierte IP‑Adressen  
  - Zwei‑Faktor‑Authentifizierung via E‑Mail oder App  
  - Regelmäßige Passwortrotation  
- Datenisolation: Die medizinischen Daten jeder Praxis werden vollständig getrennt gespeichert. Ein Zugriff zwischen den Praxisinstanzen ist technisch ausgeschlossen.  
- Systemadministration: Erfolgt analog zur Vertrauensstelle über einen spezialisierten Anbieter.

---

## 9. Sicherheitsmaßnahmen

### 9.1 Vertrauensstelle (IDAT)

*(Inhalt gemäß Kapitel 8.1 und technische sowie organisatorische Maßnahmen für die IDAT-Verwaltung einfügen.)*

### 9.2 TDS‑Webserver (MDAT)

*(Inhalt gemäß Kapitel 8.2 und technische sowie organisatorische Maßnahmen für die MDAT-Verwaltung einfügen.)*

---

## 10. Einwilligungen und Forschungsfreigaben

Für die Nutzung des KTDS im Rahmen der ärztlichen Behandlung ist keine gesonderte Einwilligung erforderlich.  
Eine Einwilligung wird jedoch notwendig, wenn personenbezogene Daten an Dritte weitergegeben werden und dafür keine gesetzliche Grundlage besteht (z. B. Meldung an Krebsregister).  

**Breiter Forschungsconsent (Broad Consent):**  
Das KTDS unterstützt die Erfassung und Dokumentation eines Broad Consent nach MII/NUM. Hierdurch können Patient:innen die Nutzung ihrer Daten für aktuelle und zukünftige Forschungsprojekte zulassen oder einschränken. Der Consent ist digital dokumentiert, versioniert und widerrufbar.  

Ein Austausch mit externen Stellen (Register, Wissenschaftler etc.) erfolgt ausschließlich auf Grundlage dokumentierter Einwilligungen oder gesetzlicher Verpflichtungen. Ein Widerruf führt dazu, dass keine neuen Datensätze herausgegeben werden; bestehende Datensätze werden soweit rechtlich zulässig anonymisiert oder gelöscht.  

> 💡 **Empfehlung:** Definieren Sie Prozesse zur Versionierung und Archivierung von Einwilligungen (z. B. bei Änderung der Datenschutz‑Hinweise). Prüfen Sie, ob ein zentraler Consent‑Hub (wie in der MII) genutzt werden soll.

---

## 11. Aufbewahrung und Löschung

Die Aufbewahrungsdauer richtet sich nach gesetzlichen Vorgaben und berufsrechtlichen Dokumentationspflichten:  
- **Behandlungsdaten (MDAT):** 10 Jahre nach Abschluss der Behandlung.  
- **Forschungsdaten:** 5 Jahre nach Abschluss des Projekts. Danach werden sie anonymisiert oder gelöscht.  
- **Logdaten:** 1 Jahr. Anschließend werden sie aggregiert oder vollständig gelöscht.  

Löschungen erfolgen auf Veranlassung der Praxis und können innerhalb der KTDS‑Instanz durchgeführt werden. Die Vertrauensstelle dokumentiert die Löschvorgänge (Audit‑Trail).  
Die Plattform ermöglicht eine nachvollziehbare, protokollierte Löschung medizinischer Daten sowie die Anonymisierung oder Entfernung von IDAT auf Anfrage.

---

## 12. Fristen (Speicherdauer)

Die Fristen sind in Kapitel 11 beschrieben. Sie werden zusätzlich in automatisierten Löschjobs umgesetzt.  

> ⚠️ **Kommentar:** Beschreiben Sie, wie die Fristen technisch überwacht werden (z. B. mittels Scheduler und Bericht an den DSB).

---

## 13. Datenschutz‑Folgenabschätzung (DSFA)

Die Verarbeitung von Gesundheitsdaten in Verbindung mit Pseudonymisierung stellt ein erhöhtes Risiko dar. Daher wurde eine DSFA gemäß Art. 35 DSGVO durchgeführt.  

Sie bewertet:  
- Notwendigkeit und Verhältnismäßigkeit der Verarbeitungen: Zweckbindung, Datenminimierung, Pseudonymisierung.  
- Risiken für die Rechte und Freiheiten der Betroffenen: unbefugter Zugriff, fehlerhafte Pseudonymisierung, Datenverluste.  
- Wirksamkeit der TOMs (siehe Kapitel 9): Verschlüsselung, Zugriffskontrollen, Audit‑Logs.  

**Ergebnis:** Restrisiken werden als vertretbar eingestuft, solange die definierten Maßnahmen umgesetzt und regelmäßig überprüft werden. Eine jährliche Neubewertung in Kooperation mit der Aufsichtsbehörde wird empfohlen.  

> 🔄 **Empfehlung:** Dokumentieren Sie die DSFA (z. B. mit dem TMF DSFA‑Formular) und speichern Sie sie im Anhang. Wiederholen Sie die DSFA bei wesentlichen Änderungen (z. B. Einführung neuer Module).

---

## 14. Umsetzung von Betroffenenrechten

Das KTDS unterstützt die Betroffenenrechte nach DSGVO:  
- **Auskunft (Art. 15 DSGVO):** Patient:innen können über ihre Praxis eine Auskunft anfordern. Die KTDS‑Exportfunktion liefert alle MDAT und IDAT (nach entsprechender Freigabe) in maschinenlesbarer Form.  
- **Berichtigung (Art. 16 DSGVO):** Falsche Daten können über die Weboberfläche korrigiert werden. Änderungen werden im Audit‑Log festgehalten.  
- **Löschung/Einschränkung (Art. 17/18 DSGVO):** Auf Antrag der Betroffenen können Daten gelöscht oder gesperrt werden, sofern keine gesetzlichen Aufbewahrungsfristen bestehen.  
- **Datenübertragbarkeit (Art. 20 DSGVO):** MDAT können in einem strukturierten, gängigen Format bereitgestellt werden.  
- **Widerspruch (Art. 21 DSGVO):** Betroffene können einer Verarbeitung widersprechen, z. B. der Nutzung für Forschung.  

Alle Anfragen werden durch die Praxis entgegengenommen und über das KTDS bearbeitet. Protokolle sind zur Nachweisführung aufzubewahren.  

> 📋 **Empfehlung:** Definieren Sie interne Abläufe, wie Anfragen entgegengenommen, geprüft und beantwortet werden. Schulen Sie das Praxispersonal entsprechend.

---

## 15. Anhang

- Glossar: Liste zentraler Begriffe (IDAT, MDAT, DIZ, Pseudonym, Broad Consent, etc.).  
- Literaturverzeichnis: DSGVO, BDSG, TMF‑Leitfäden, MII‑Dokumente, Landesgesetze.  
- DSFA‑Formulare: Dokumentation der durchgeführten DSFA für Machbarkeitsanfragen, verteilte Analysen und Daten‑Herausgaben.  
- Musterverträge: Auftragsverarbeitungsvertrag (AVV), Muster Einwilligungstexte (Broad Consent).  
- Prozessbeschreibungen: SOPs für Machbarkeitsanfragen, verteilte Analysen, Datenexporte und Betroffenenanfragen.  

> ⚠️ **Kommentar:** Die Anhänge sollten regelmäßig gepflegt und an neue rechtliche Rahmenbedingungen angepasst werden. Empfohlen wird eine digitale Ablage mit Versionsverwaltung.
