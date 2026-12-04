declare base-uri "file:///sciezka_do_katalogu/XPath-XSLT/";

(: 26
for $k in doc('swiat.xml')/SWIAT/KONTYNENTY/KONTYNENT
return <KRAJ>
  {$k/NAZWA, $k/STOLICA}
</KRAJ>
:)

(: 27
for $k in doc('swiat.xml')/SWIAT/KRAJE/KRAJ
return <KRAJ>
  {$k/NAZWA, $k/STOLICA}
</KRAJ>
:)

(: 28
for $k in doc('swiat.xml')/SWIAT/KRAJE/KRAJ[starts-with(NAZWA,'A')]
return <KRAJ>
  {$k/NAZWA, $k/STOLICA}
</KRAJ>
:)

(: 29
for $k in doc('swiat.xml')/SWIAT/KRAJE/KRAJ[substring(NAZWA,1,1)=substring(STOLICA,1,1)]
return <KRAJ>
  {$k/NAZWA, $k/STOLICA}
</KRAJ>
:)

(: 30
doc('swiat.xml')//KRAJ
:)

(: 31
doc('../zesp_prac.xml')
:)

(: 32
doc('../zesp_prac.xml')/ZESPOLY/ROW/PRACOWNICY/ROW/NAZWISKO
:)

(: 33
doc('../zesp_prac.xml')/ZESPOLY/ROW[NAZWA='SYSTEMY EKSPERCKIE']/PRACOWNICY/ROW/NAZWISKO/text()
:)

(: 34
count(doc('../zesp_prac.xml')/ZESPOLY/ROW[ID_ZESP=10]/PRACOWNICY/ROW)
:)

(: 35
doc('../zesp_prac.xml')/ZESPOLY/ROW/PRACOWNICY/ROW[ID_SZEFA=100]/NAZWISKO
:)

(: 36 :)
sum(doc('../zesp_prac.xml')/ZESPOLY/ROW[PRACOWNICY/ROW/NAZWISKO='BRZEZINSKI']/PRACOWNICY/ROW/PLACA_POD)
