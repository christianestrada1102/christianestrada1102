# Three Claudes: the piece shows each agent once, so the first one takes the place of the other two.
# perl -0pi parade.pl file.svg
if (m{<g transform="translate\(252 96\)">(.*?)</g></g>(?=<g transform="translate\(126 96\)">)}s) {
  my $claude = $1;
  # Each one blinks and steps at its own moment
  my $copy = sub { my ($x, $blink, $step) = @_; my $c = $claude;
    $c =~ s{(class="li" style="animation-delay:)0s}{$1-${blink}s}g;
    $c =~ s{(class="lg" style="animation-delay:)(-?[\d.]+)s}{sprintf '%s%.3fs', $1, $2 - $step}ge;
    qq{<g transform="translate($x 96)">$c</g></g>} };
  my $two = $copy->(126, 1.7, .12) . $copy->(0, 3.4, .24);
  s{<g transform="translate\(126 96\)">.*</g>(?=</g></svg>)}{$two}s;
  s{(<desc[^>]*>)[^<]*}{$1Three Claudes walking};
}
