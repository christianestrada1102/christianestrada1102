# Luna, a white cat, walks in front of the three Claudes, and Lin, the penguin of Mi Linux, behind them. perl -0pi luna.pl file.svg   (LIGHT=1 for the light page: she gets a gray outline)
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
my @lin = (
  '.....kkkkkkk.....',
  '...kkkkkkkkkkk...',
  '..kkwwwkkkwwwkk..',
  '..kwwwwwkwwwwwk..',
  '..kwweewwweewwk..',
  '..kwewwewewwewk..',
  '..kwwwwbbbwwwwk..',
  '..kkwwwwbwwwwkk..',
  '.kkkkwwwwwwwkkkk.',
  'kk.kwwwwwwwwwk.kk',
  '...kwwwwwwwwwk...',
  '...kkwwwwwwwkk...',
);
my %f = (k => $ENV{LIGHT} ? '#3a3f45' : '#5e6369', w => $white, e => $eye, b => $gray); my %l = map { $_ => '' } keys %f;
for my $y (0 .. $#lin) { my $r = $y + 5; while ($lin[$y] =~ /([kweb])\1*/g) { my ($c, $w, $x) = ($1, length $&, $-[0]); $l{$c} .= "M$x ${r}h${w}v1.1h-${w}z" } }
my $ball = $ENV{LIGHT} ? $gray : $white;
my $feet = join '', map { my ($x, $t) = @$_; qq{<g class="lg" style="animation-delay:${t}s"><path d="M$x 16h3v2h-3z" fill="$gray"/></g>} } [4, -.05], [10, -.41];
my $lin = qq{<g transform="translate(-118 96)"><g transform="scale(2.8333) translate(-8.5 -18)">$feet<g class="ln"><g class="la"><path d="M8 3h1v2h-1zM9 1h1v2h-1z" fill="$gray"/><path d="M10 -3h2v4h-2zM9 -2h4v2h-4z" fill="$ball"/></g>} . join('', map { qq{<path d="$l{$_}" fill="$f{$_}"/>} } qw(k w b e)) . '</g></g></g>';
s{(<g class="pd" style="transform:translateX\(374px\)">)}{$1$luna$lin};
# A longer line needs a longer way in and out
s|\.pd\{animation:pd 19\.6s linear -8\.23s infinite\}\@keyframes pd\{from\{transform:translateX\(-332px\)\}to\{transform:translateX\(1080px\)\}|.lt{transform-box:fill-box;transform-origin:100% 100%;animation:lt 1.3s ease-in-out infinite alternate}\@keyframes lt{from{transform:rotate(-7deg)}to{transform:rotate(11deg)}}.ln{transform-origin:8.5px 18px;animation:ln .36s ease-in-out infinite alternate}\@keyframes ln{from{transform:rotate(-4deg)}to{transform:rotate(4deg)}}.la{transform-origin:8.5px 5px;animation:la .72s ease-in-out -.2s infinite alternate}\@keyframes la{from{transform:rotate(-9deg)}to{transform:rotate(9deg)}}.pd{animation:pd 22.8s linear -11.4s infinite}\@keyframes pd{from{transform:translateX(-450px)}to{transform:translateX(1200px)}|;
s{Three Claudes walking}{Luna the white cat, three Claudes and Lin the penguin walking};
