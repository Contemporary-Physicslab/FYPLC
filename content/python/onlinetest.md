---
author: 
  - Sint
---
# Vragen van de week

## Ik ben pleite

Na een succesvolle pakjesavond vertrekt Sinterklaas op 6 december met zijn stoomboot vanuit Nederland richting Spanje. De hoofdmachinist wil zo snel mogelijk naar huis, maar Sinterklaas maakt zich zorgen over het brandstofverbruik. Bovendien heeft de stoomboot onderweg te maken met een wisselende zeestroming.

Sinterklaas vraagt Piet om met behulp van Python te bepalen hoe hij het beste naar Spanje kan varen.

### Het natuurkundige model

De totale vaarafstand bedraagt 2000 km. De weerstandskracht die de stoomboot ondervindt, wordt gegeven door:

$$F_\mathrm{w} = kv^2$$

Hierin is $v$ de snelheid van de stoomboot ten opzichte van het water en $k$ een weerstandsconstante.

Het vermogen dat de motor moet leveren om met constante snelheid ten opzichte van het water te varen, is:

$$P = F_\mathrm{w}v = kv^3$$

De zeestroming varieert tijdens de reis volgens:

$$v_\mathrm{stroming}(t) = 2\sin\left(\frac{2\pi t}{T}\right)$$

waarbij $T = 12$ uur. Een positieve stromingssnelheid betekent dat de stroming richting Spanje staat.

Gebruik de volgende gegevens:

| Grootheid | Symbool | Waarde |
|---|---|---|
| Vaarafstand | $L$ | 2000 km |
| Weerstandsconstante | $k$ | 500 kg/m |
| Periode zeestroming | $T$ | 12 uur |
| Beschikbare energie | $E_\mathrm{max}$ | $5 \cdot 10^{10}$ J |
| Tijdstap | $\Delta t$ | 60 s |
| Initiële gekozen vaarsnelheid | $v$ | 6 m/s |

**Let op:** gebruik SI-eenheden in je berekeningen.

**Vraag A**

1. Schrijf een functie `power(v)` die het benodigde motorvermogen 
   retourneert voor een gegeven snelheid `v`.
2. Maak met NumPy een array met 100 snelheden tussen 3 en 10 m/s.
3. Plot het benodigde motorvermogen als functie van de snelheid.

Voorzie de grafiek van correcte aslabels en eenheden.

```{pyodide}
# Hier je code
```

**Vraag B**

De snelheid van de stoomboot ten opzichte van de aarde is:

$$v_\mathrm{boot}(t) = v + v_\mathrm{stroming}(t)$$

Gedurende een kleine tijdstap $\Delta t$ legt de stoomboot bij benadering de volgende afstand af:

$$\Delta x = v_\mathrm{boot}(t)\Delta t$$

De hoeveelheid energie die gedurende deze tijdstap wordt verbruikt, is:

$$\Delta E = P\Delta t$$

Neem aan dat de stoomboot met een constante snelheid van 6 m/s ten opzichte van het water vaart.

Schrijf een programma dat met behulp van een `while`-loop de positie van de stoomboot en het totale energieverbruik berekent totdat Spanje is bereikt.

Bereken en print:

- De totale reistijd in uren.
- De totale hoeveelheid verbruikte energie in joule.
- Of de stoomboot voldoende energie heeft om Spanje te bereiken.

```{pyodide}
# Hier je code
```

**Vraag C**

Sinterklaas wil zo snel mogelijk in Spanje zijn, zonder onderweg zonder brandstof te komen zitten.

1. Schrijf een functie `journey(v)` die voor een gegeven constante snelheid ten opzichte van het water zowel de totale reistijd als het energieverbruik retourneert.
2. Gebruik een `for`-loop om alle snelheden tussen 3 en 10 m/s te onderzoeken, met stapjes van 0,1 m/s.
3. Bepaal de snelheid waarbij Sinterklaas zo snel mogelijk in Spanje aankomt zonder de beschikbare hoeveelheid energie te overschrijden.

Print de optimale snelheid, de bijbehorende reistijd en het totale energieverbruik.

```{pyodide}
# Hier je code
```

**Vraag D**

Maak een grafiek van het totale energieverbruik als functie van de snelheid van de stoomboot.

Geef in dezelfde grafiek de maximaal beschikbare hoeveelheid energie weer met een horizontale lijn.

Leg op basis van de grafiek en de gegeven vergelijkingen uit waarom langzamer varen energie bespaart, ondanks dat de motor langer aanstaat.

```{pyodide}
# Hier je code
```

**Bonusvraag**

Programmeerpiet stelt voor om de optimale snelheid van de stoomboot als volgt te berekenen:

```{pyodide}
v = np.linspace(3, 10, 71)

P = power(v)
t = L / v

E = P * t

v_opt = v[np.argmin(E)]
```

Leg uit waarom deze code niet de juiste oplossing geeft voor het probleem van Sinterklaas.

Benoem zowel een natuurkundig als een algoritmisch probleem.


## Dobbelen
Iemand gooit met twee dobbelstenen. Hij ziet een dobbelsteen, daarop de waarde 6. Wat is de kans dat het totaal aantal ogen 10 of hoger is?


```{pyodide}
### Your code
```

## Sorteren
Gegeven een array met unieke integers, bijvoorbeeld [1, 5, 2, 6, 4, 3, 8,]. Schrijf een code die deze array sorteert [1,2,3,4,6,8], zonder gebruik te maken van bestaande functies (zoals np.sort()).

Klaar? Test met `array = np.arange(100,0,-1)`

```{pyodide}
import numpy as np
array = np.array([20, 1, 5, 2, 6, 4, 3, 8, 2, 3, 4, 6, 8, 9,10, 15, 12, 11, 13, 14, 16, 17, 18, 19])

### Your code
```

## DNA

Een DNA triplet is bijvoorbeeld: ACT. Gespiegeld zou deze triplet lezen: TCA. Gegeven de DNA sequence opgeslagen in [DNA.dat](DNA.dat), breek deze op in triplets en vind de index van de derde instance waarbij het triplet gevolgd wordt door z'n eigen gespiegelde triplet.



```{pyodide}
import numpy as np

### Your code
```

## Munt gooien

Je gooit 10x een munt. Wat is de kans op tenminste 4x kop?

```{pyodide}
import numpy as np

### Your code
```