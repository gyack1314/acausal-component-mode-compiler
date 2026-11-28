component Storage(p: thermal, C: positive, initial: K)
  state t(unit K, initial=initial)
  derivative t = p.flow / C
  p.effort = t
end
component Transfer(a: thermal, b: thermal, G: nonnegative)
  a.flow = G * (a.effort - b.effort)
  a.flow + b.flow = 0
end
component Context(q: thermal, supplied: K)
  q.effort = supplied
end
component Unbound(q: thermal)
  q.flow = 0
end
