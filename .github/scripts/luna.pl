# Luna, a white cat, walks in front of the three Claudes. perl -0pi luna.pl file.svg   (LIGHT=1 for the light page: she gets a gray outline)
my @cat = (
  '............#.......#...',
  '............##.....##...',
  '............#o#####o#...',
  '............#########...',
  '............##e###e##...',
  '............##e###e##...',
  '....############o####...',
  '...##################...',
  '...#################....',
  '...################.....',
  '...###############......',
  '....#############.......',
);
my ($white, $gray, $eye) = $ENV{LIGHT} ? ('#ffffff', '#a5a7a9', '#141413') : ('#f0f6fc', '#a5a7a9', '#141413');
my %d = map { $_ => '' } qw(# o e);
for my $y (0 .. $#cat) { while ($cat[$y] =~ /(#|o|e)\1*/g) { my ($c, $w, $x) = ($1, length $&, $-[0]); $d{$c} .= "M$x ${y}h${w}v1h-${w}z" } }
my $all = $d{'#'} . $d{o} . $d{e};
my $tail = 'M0 0h2v1h1v3h1v3h1v2h-3v-2h-1v-3h-1z';
my $legs = join '', map { my ($x, $t) = @$_; qq{<g class="lg" style="animation-delay:${t}s"><path d="M$x 11h2v4h-2z" fill="$white"/></g>} } [4, -.05], [7, -.41], [13, -.41], [16, -.05];
my $body = qq{<g class="lt"><path d="$tail" fill="$white"/></g>$legs<path d="$all" fill="$white"/>};
# The outline is the same drawing, thicker and behind
my $line = $ENV{LIGHT} ? do { (my $b = $body) =~ s{fill="$white"}{fill="$gray" stroke="$gray" stroke-width="1.1"}g; $b } : '';
my $luna = qq{<g transform="translate(372 96)"><g transform="scale(2.8333) translate(-12 -15)">$line$body<path d="$d{o}" fill="$gray"/><path d="$d{e}" fill="$eye"/><path class="li" style="animation-delay:-2.6s" d="M14 4h1v2h-1zM18 4h1v2h-1z" fill="$white"/></g></g>};
s{(<g class="pd" style="transform:translateX\()374(px\)">)}{${1}314$2$luna};
# A longer line needs a longer way in
s|\.pd\{animation:pd 19\.6s linear -8\.23s infinite\}\@keyframes pd\{from\{transform:translateX\(-332px\)\}|.lt{transform-box:fill-box;transform-origin:100% 100%;animation:lt 1.3s ease-in-out infinite alternate}\@keyframes lt{from{transform:rotate(-7deg)}to{transform:rotate(11deg)}}.pd{animation:pd 21.2s linear -10.6s infinite}\@keyframes pd{from{transform:translateX(-450px)}|;
s{Three Claudes walking}{Luna the white cat and three Claudes walking};
