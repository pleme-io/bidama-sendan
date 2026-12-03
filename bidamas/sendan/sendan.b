@moduledoc """
sendan (船団, a fleet): the blue bidamas a fleet of machines runs on: Nix from blue, split-horizon DNS, VPN detours, proxies, credential diagnosis, and history lenses. Each member is its own bidama in its own repository, pinned in this distribution's Bluefile by `source(...)`, and reached as `<member>::<word>` after `use("<member>")`.

    length(members) #=> 6
"""

@doc """
members: the bidamas of the fleet, in the order they joined it.

    nth(0, members) #=> "kakehashi"
"""
def members()
  %w[kakehashi toride ukai keiyu shinsatsu utsushi]
end

test "members names each bidama once"
  assert length(members) == 6
  assert members[0] == "kakehashi"
end
