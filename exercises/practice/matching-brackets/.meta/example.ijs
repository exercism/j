clean_input=: #~ e.&'()[]{}'
pairwise   =: 2&(]\)
find_pair  =: '{}'&-: +. '[]'&-: +. '()'&-:
index_pairs=: [: (, >:)@I. find_pair"1@:pairwise
remove_pair=: {~ i.@# -. index_pairs

is_paired   =: '' -: remove_pair^:_ @: clean_input
