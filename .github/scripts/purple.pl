# The languages of the ring in purples and grays: perl -pi purple.pl file.svg
# Every shade keeps how dark it was, so the ring keeps its volume. Grays and text stay as they are.
use List::Util qw(max min);
sub tone { my ($to, $f) = @_; join '', '#', map { sprintf '%02x', min(255, int(hex($_) * $f + .5)) } $to =~ /../g }
sub purple {
  my $h = lc shift; my ($r, $g, $b) = map hex, $h =~ /../g; my $v = max($r, $g, $b); my $d = $v - min($r, $g, $b);
  return "#$h" if $v < 66 or $d / $v < .18;
  return tone('8844aa', $v / 165) if $h =~ /^(3572a5|29567c|21425f|3776ab)$/;      # Python
  my $hue = 60 * ($v == $r ? ($g - $b) / $d : $v == $g ? 2 + ($b - $r) / $d : 4 + ($r - $g) / $d); $hue += 360 if $hue < 0;
  return tone('ab53d4', $v / 241) if $hue >= 40 && $hue < 75;                       # JavaScript
  return tone('b0b6bc', $v / 222) if $hue < 40;                                     # Rust
  return tone('d4b5ec', $v / 198) if $hue >= 190 && $hue < 230;                     # TypeScript
  return "#$h" if $hue >= 230 && $hue < 300;                                        # C#, already purple
  return tone('8f7aa8', $v / 200);
}
s/#([0-9a-fA-F]{6})\b/purple($1)/ge;
