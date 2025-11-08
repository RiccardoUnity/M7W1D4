VAR quadro = 0
VAR finestra = 0
VAR vestitoSporco = false
VAR statua = false

-> MAIN

=== MAIN ===
Entri nella stanza e ti chiedi #blue

* [cosa ci faccio qui proprio ora] Devo per forza fare questo esercizio?
* [cos'è quella statua nell'angolo in fondo] Una statua attira la tua atenzione
~ statua = true
* [da dove arriva questo odore nauseabondo] Annusi l'aria con profondi e lenti respiri che ti riempiono i polmoni con un stantio odore di mobili vecchi e muffa

- Cammini in centro la stanza, -> MAIN.CENTRO_DELLA_STANZA

= CENTRO_DELLA_STANZA
- Ti guardi intorno e pensi che <> 
{la stanza sia bella grande |sia troppo scuro |cominci a fare freddo |vorresti andartene}
- Cosa fai?
{statua:
* [Vai verso la statua] La statua si muove e ti mangia #red 
-> FINE
}
+ [Vai verso il quadro] -> QUADRO
+ [Fai un salto sul posto] Si solleva un sacco di polvere
    ++ [Ti ricomponi e alzi la testa] Di sfuggita ti sembra di aver visto qualcosa muoversi -> MAIN.CENTRO_DELLA_STANZA
+ [Guardi dalla finestra] -> FINESTRA

=== QUADRO ===
- Ti avvicini al quadro e lo fissi. -> QUADRO.FISSARE
= FISSARE
~ quadro++
- Che cosa stai guardando?

{quadro > 1:
* [Guardi a destra] Due bambini che giocano assieme ad un videogioco -> QUADRO.FISSARE
}
{quadro > 1 && vestitoSporco:
* [Guardi in alto] Le nuvole lasciano intravvedere un raggio di Sole ... "Mi ricorda la pubblicità della lavatrice" -> QUADRO.FISSARE
}
{quadro > 3 && finestra > 0:
~ statua = true
* [Guardi a sinistra] Vedi una statua -> QUADRO.FISSARE
}
* [Guardi al centro] Una casetta di marzapane mezza mangiata -> QUADRO.FISSARE
* [Guardi in basso] Un cinghiale sta correndo nel bosco con in bocca un pezzo di torta -> QUADRO.FISSARE

+ [Torni al centro della stanza] -> MAIN.CENTRO_DELLA_STANZA

=== FINESTRA ===
~ finestra++

- La finestra è sporca e piena di ditate

{finestra > 1:
+ "Chi ha messo le mani"  -> FINESTRA.DI_FRONTE
- else:
+ "Non si vede niente"  -> FINESTRA.DI_FRONTE
}
+ "Ma si può lasciare una stanza in queste condizioni?"  -> FINESTRA.DI_FRONTE

= DI_FRONTE
- Con una mano pulisci una porzione del vetro per vedere meglio fuori
+ [Ti pulisci la mano sporca sul vestito] Il vestito si sporca e guardi fuori
~ vestitoSporco = true
+ [Guardi fuori]

- "È troppo buio per vedere qualcosa"
+ [Torni al centro della stanza] -> MAIN.CENTRO_DELLA_STANZA

=== FINE ===

-> END