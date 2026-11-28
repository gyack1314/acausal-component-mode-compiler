use basic
instance left = Storage(C=2,initial=300)
instance right = Storage(C=3,initial=322)
instance resistor = Transfer(G=0.5)
instance source = Context(supplied=input ambient)
connect left.p to resistor.a
connect resistor.b to source.q
constraint left.p.effort = resistor.a.effort
mode idle { right.p.flow = 0 }
mode joined { connect left.p to right.p; continuous left.t, right.t }
mode exchange { connect right.p to source.q; continuous left.t; reinit right.t }
