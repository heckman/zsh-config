# Check ~ and ~/projects/*
for p in ~/*.code-workspace(.N) ~/projects/*/*.code-workspace(.N)
do
  alias "c.${p:t:r}"="code -r ${(q)p}"
done

