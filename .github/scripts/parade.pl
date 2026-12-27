# Only Claude walks: the piece's other two agents are taken out.
# perl -0pi parade.pl file.svg
s{<g transform="translate\(126 96\)">.*</g>(?=</g></svg>)}{}s;
s{(<desc[^>]*>)[^<]*}{$1Claude walking};
