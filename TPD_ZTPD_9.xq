(: 5 :)
doc("db/bib/bib.xml")//author/last

(: 6 :)
for $b in doc("db/bib/bib.xml")//book
for $t in $b/title
for $a in $b/author
return
  <ksiazka>
    {$a}
    {$t}
  </ksiazka>

(: 7 :)
for $b in doc("db/bib/bib.xml")//book
for $t in $b/title
for $a in $b/author
return
  <ksiazka>
    <autor>{$a/last/text()}{$a/first/text()}</autor>
    <tytul>{$t/text()}</tytul>
  </ksiazka>

(: 8 :)
for $b in doc("db/bib/bib.xml")//book
for $t in $b/title
for $a in $b/author
return
  <ksiazka>
    <autor>{concat($a/last, " ", $a/first)}</autor>
    <tytul>{$t/text()}</tytul>
  </ksiazka>

(: 9 :)
<wynik>{
  for $b in doc("db/bib/bib.xml")//book
  for $t in $b/title
  for $a in $b/author
  return
    <ksiazka>
      <autor>{concat($a/last, " ", $a/first)}</autor>
      <tytul>{$t/text()}</tytul>
    </ksiazka>
}</wynik>

(: 10 :)
<imiona>{
  for $f in doc("db/bib/bib.xml")//book[title = "Data on the Web"]/author/first
  return <imie>{$f/text()}</imie>
}</imiona>

(: 11a :)
<DataOnTheWeb>{
  doc("db/bib/bib.xml")//book[title = "Data on the Web"]
}</DataOnTheWeb>

(: 11b :)
<DataOnTheWeb>{
  for $b in doc("db/bib/bib.xml")//book
  where $b/title = "Data on the Web"
  return $b
}</DataOnTheWeb>

(: 12 :)
<Data>{
  for $b in doc("db/bib/bib.xml")//book
  where contains($b/title, "Data")
  for $l in $b/author/last
  return <nazwisko>{$l/text()}</nazwisko>
}</Data>

(: 13 :)
<Data>{
  for $b in doc("db/bib/bib.xml")//book
  where contains($b/title, "Data")
  return (
    $b/title,
    for $l in $b/author/last
    return <nazwisko>{$l/text()}</nazwisko>
  )
}</Data>

(: 14 :)
for $b in doc("db/bib/bib.xml")//book
where count($b/author) <= 2
return $b/title

(: 15 :)
for $b in doc("db/bib/bib.xml")//book
return
  <ksiazka>
    {$b/title}
    <autorow>{count($b/author)}</autorow>
  </ksiazka>

(: 16 :)
let $lata := doc("db/bib/bib.xml")//book/@year
return <przedział>{min($lata)} - {max($lata)}</przedział>

(: 17 :)
let $ceny := doc("db/bib/bib.xml")//book/price
return <różnica>{max($ceny) - min($ceny)}</różnica>

(: 18 :)
<najtańsze>{
  let $minCena := min(doc("db/bib/bib.xml")//book/price)
  for $b in doc("db/bib/bib.xml")//book
  where $b/price = $minCena
  return
    <najtańsza>
      {$b/title}
      {$b/author}
    </najtańsza>
}</najtańsze>

(: 19 :)
for $last in distinct-values(doc("db/bib/bib.xml")//author/last)
return
  <autor>
    <last>{$last}</last>
    {doc("db/bib/bib.xml")//book[author/last = $last]/title}
  </autor>

(: 20 :)
<wynik>{
  collection("db/shakespeare")/PLAY/TITLE
}</wynik>

(: 21 :)
for $p in collection("db/shakespeare")/PLAY
where some $l in $p//LINE satisfies contains($l, "or not to be")
return $p/TITLE

(: 22 :)
<wynik>{
  for $p in collection("db/shakespeare")/PLAY
  return
    <sztuka tytul="{$p/TITLE}">
      <postaci>{count($p//PERSONA)}</postaci>
      <aktow>{count($p//ACT)}</aktow>
      <scen>{count($p//SCENE)}</scen>
    </sztuka>
}</wynik>
