      weißer_zauberer(saruman).
      weißer_zauberer(gandalf).
      freund(frodo,sam).
      unterstützt(saruman,sauron).
      unterstützt(X,frodo) :- weißer_zauberer(X).
      unterstützt(X,frodo) :- freund(frodo,X).
      ringgemeinschaft(aragon).
      ringgemeinschaft(X):- unterstützt(X, frodo).
      ringträger(frodo).
      saurons_feind(X) :- ringträger(X).
      saurons_feind(X) :- ringgemeinschaft(X).
